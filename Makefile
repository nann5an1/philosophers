# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nsan <nsan@student.42.fr>                  +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/12/01 13:53:46 by nsan              #+#    #+#              #
#    Updated: 2024/12/01 13:53:48 by nsan             ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

PROG 	= philo
SRCS 	= action.c initialize.c monitor.c utils.c philo.c threads.c utils_2.c
OBJS 	= ${SRCS:.c=.o}
HEADER	= -Iincludes
CC 		= cc
CFLAGS 	= -Wall -Wextra -Werror
#-g -fsanitize=thread
#LIB = -lpthread

all: 		${PROG}

${PROG}:	${OBJS}
		${CC} ${CFLAGS} ${OBJS} ${HEADER} -o ${PROG}
#${LIB}

%.o: %.c
		$(CC) ${CFLAGS} ${HEADER} -c $< -o $@

clean:
		rm -f ${OBJS}

fclean:
		rm -f ${PROG} ${OBJS}

re:			fclean all

.PHONY: all clean fclean re