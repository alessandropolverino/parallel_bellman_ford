resultfile_opt0 = ./data/exec_data_opt0.csv
resultfile_opt1 = ./data/exec_data_opt1.csv
resultfile_opt2 = ./data/exec_data_opt2.csv
resultfile_opt3 = ./data/exec_data_opt3.csv
inputs_dir = ./data/inputs
outputs_dir = ./data/outputs

CC = gcc
mpirunner = mpiexec
mpicompiler = mpicc

all: clean build

build: compile0 compile1 compile2 compile3 

test: test0 test0_cuda test1 test1_cuda test2 test2_cuda test3 test3_cuda

test_only_cuda: test0_cuda test1_cuda test2_cuda test3_cuda

compile0:
	if ! [ -d "./build" ]; then mkdir "./build"; fi

	$(CC) -O0 -c -o ./build/graph.o ./src/utility/graph.c 
	$(CC) -O0 -c -o ./build/save_results.o ./src/utility/save_results.c

	$(CC) -O0 -o ./build/graph_generator ./src/graph_gen.c ./build/graph.o

	$(CC) -O0 -o ./build/bellman-ford-serial_opt0 ./src/serial-version/bellman-ford-serial.c ./build/graph.o ./build/save_results.o 
	$(CC) -O0 -fopenmp -o ./build/only_OMP_bellman-ford_opt0 ./src/goal-1/only_OMP_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O0 -cc=$(CC) -o ./build/only_MPI_bellman-ford_opt0 ./src/goal-1/only_MPI_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O0 -fopenmp -cc=$(CC) -o ./build/goal_1_bellman-ford_opt0 ./src/goal-1/goal_1_bellman-ford.c ./build/graph.o ./build/save_results.o 
	nvcc -Xcompiler -O0 -o ./build/only_cuda_bellman-ford_opt0 ./src/goal-2/only_cuda_bellman-ford.cu ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -fopenmp -O0 -o ./build/goal_2_bellman-ford_opt0 ./src/goal-2/goal_2_bellman-ford.cu ./build/graph.o ./build/save_results.o 
	rm -rf ./build/*.o

compile1:
	if ! [ -d "./build" ]; then mkdir "./build"; fi

	$(CC) -O1 -c -o ./build/graph.o ./src/utility/graph.c 
	$(CC) -O1 -c -o ./build/save_results.o ./src/utility/save_results.c

	$(CC) -O1 -o ./build/graph_generator ./src/graph_gen.c ./build/graph.o

	$(CC) -O1 -o ./build/bellman-ford-serial_opt1 ./src/serial-version/bellman-ford-serial.c ./build/graph.o ./build/save_results.o 
	$(CC) -O1 -fopenmp -o ./build/only_OMP_bellman-ford_opt1 ./src/goal-1/only_OMP_bellman-ford.c ./build/graph.o ./build/save_results.o
	$(mpicompiler) -O1 -cc=$(CC) -o ./build/only_MPI_bellman-ford_opt1 ./src/goal-1/only_MPI_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O1 -fopenmp -cc=$(CC) -o ./build/goal_1_bellman-ford_opt1 ./src/goal-1/goal_1_bellman-ford.c ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -O1 -o ./build/only_cuda_bellman-ford_opt1 ./src/goal-2/only_cuda_bellman-ford.cu ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -fopenmp -O1 -o ./build/goal_2_bellman-ford_opt1 ./src/goal-2/goal_2_bellman-ford.cu ./build/graph.o ./build/save_results.o
	rm -rf ./build/*.o


compile2:
	if ! [ -d "./build" ]; then mkdir "./build"; fi

	$(CC) -O2 -c -o ./build/graph.o ./src/utility/graph.c 
	$(CC) -O2 -c -o ./build/save_results.o ./src/utility/save_results.c

	$(CC) -O2 -o ./build/graph_generator ./src/graph_gen.c ./build/graph.o

	$(CC) -O2 -o ./build/bellman-ford-serial_opt2 ./src/serial-version/bellman-ford-serial.c ./build/graph.o ./build/save_results.o 
	$(CC) -O2 -fopenmp -o ./build/only_OMP_bellman-ford_opt2 ./src/goal-1/only_OMP_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O2 -cc=$(CC) -o ./build/only_MPI_bellman-ford_opt2 ./src/goal-1/only_MPI_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O2 -fopenmp -cc=$(CC) -o ./build/goal_1_bellman-ford_opt2 ./src/goal-1/goal_1_bellman-ford.c ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -O2 -o ./build/only_cuda_bellman-ford_opt2 ./src/goal-2/only_cuda_bellman-ford.cu ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -fopenmp -O2 -o ./build/goal_2_bellman-ford_opt2 ./src/goal-2/goal_2_bellman-ford.cu ./build/graph.o ./build/save_results.o
	rm -rf ./build/*.o


compile3:
	if ! [ -d "./build" ]; then mkdir "./build"; fi

	$(CC) -O3 -c -o ./build/graph.o ./src/utility/graph.c 
	$(CC) -O3 -c -o ./build/save_results.o ./src/utility/save_results.c

	$(CC) -O3 -o ./build/graph_generator ./src/graph_gen.c ./build/graph.o

	$(CC) -O3 -o ./build/bellman-ford-serial_opt3 ./src/serial-version/bellman-ford-serial.c ./build/graph.o ./build/save_results.o 
	$(CC) -O3 -fopenmp -o ./build/only_OMP_bellman-ford_opt3 ./src/goal-1/only_OMP_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O3 -cc=$(CC) -Wall -o ./build/only_MPI_bellman-ford_opt3 ./src/goal-1/only_MPI_bellman-ford.c ./build/graph.o ./build/save_results.o 
	$(mpicompiler) -O3 -fopenmp -cc=$(CC) -Wall -o ./build/goal_1_bellman-ford_opt3 ./src/goal-1/goal_1_bellman-ford.c ./build/graph.o ./build/save_results.o 
	nvcc -Xcompiler -O3 -o ./build/only_cuda_bellman-ford_opt3 ./src/goal-2/only_cuda_bellman-ford.cu ./build/graph.o ./build/save_results.o
	nvcc -Xcompiler -fopenmp -O3 -o ./build/goal_2_bellman-ford_opt3 ./src/goal-2/goal_2_bellman-ford.cu ./build/graph.o ./build/save_results.o
	rm -rf ./build/*.o


generate_graphs:
	if ! [ -d "./data/inputs" ]; then mkdir -p "./data/inputs"; fi
	./build/graph_generator

test0:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt0) ]; then \
		touch $(resultfile_opt0); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt0); \
	fi
	echo "-------------------------------------- \n> INFO: starting tests with optimization level 0"
	for input_filename in	./data/inputs/*.bin; do \
		./build/bellman-ford-serial_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir); \
		echo "> INFO: finished serial execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
			./build/only_OMP_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_OMP_bellman-ford_opt0' execution on $$input_filename with $$num_threads threads"; \
		done; \
		for num_processes in 1 2 4 8; do \
			$(mpirunner) -n $$num_processes ./build/only_MPI_bellman-ford_opt0  $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_MPI_bellman-ford_opt0' execution on $$input_filename with $$num_processes processes"; \
		done; \
		for num_threads in 1 2 4 8; do \
			$(mpirunner) -n 2 ./build/goal_1_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt0' execution on $$input_filename with 2 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2 4; do \
			$(mpirunner) -n 4 ./build/goal_1_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt0' execution on $$input_filename with 4 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2; do \
			$(mpirunner) -n 8 ./build/goal_1_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt0' execution on $$input_filename with 8 processes and $$num_threads threads per process"; \
		done; \
		echo "> INFO: finished all parallel executions on $$input_filename\n\n"; \
	done;

test0_cuda:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt0) ]; then \
		touch $(resultfile_opt0); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt0); \
	fi
	for input_filename in	./data/inputs/*.bin; do \
		./build/only_cuda_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir); \
		echo "> INFO: finished parallel 'only_cuda_bellman-ford_opt0' execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
			for perc in 0.25 0.5 0.75; do \
				./build/goal_2_bellman-ford_opt0 $$input_filename $(resultfile_opt0) $(outputs_dir) $$num_threads $$perc; \
				echo "> INFO: finished parallel 'goal_2_bellman-ford_opt0' execution on $$input_filename with $$num_threads threads and $$perc percent on device"; \
			done; \
		done; \
	done;

test1:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt1) ]; then \
		touch $(resultfile_opt1); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt1); \
	fi
	echo "-------------------------------------- \n> INFO: starting tests with optimization level 0"
	for input_filename in	./data/inputs/*.bin; do \
		./build/bellman-ford-serial_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir); \
		echo "> INFO: finished serial execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
			./build/only_OMP_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_OMP_bellman-ford_opt1' execution on $$input_filename with $$num_threads threads"; \
		done; \
		for num_processes in 1 2 4 8; do \
			$(mpirunner) -n $$num_processes ./build/only_MPI_bellman-ford_opt1  $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_MPI_bellman-ford_opt1' execution on $$input_filename with $$num_processes processes"; \
		done; \
		for num_threads in 1 2 4 8; do \
			$(mpirunner) -n 2 ./build/goal_1_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt1' execution on $$input_filename with 2 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2 4; do \
			$(mpirunner) -n 4 ./build/goal_1_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt1' execution on $$input_filename with 4 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2; do \
			$(mpirunner) -n 8 ./build/goal_1_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt1' execution on $$input_filename with 8 processes and $$num_threads threads per process"; \
		done; \
		echo "> INFO: finished all parallel executions on $$input_filename\n\n"; \
	done;

test1_cuda:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt1) ]; then \
		touch $(resultfile_opt1); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt1); \
	fi
	for input_filename in	./data/inputs/*.bin; do \
		./build/only_cuda_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir); \
		echo "> INFO: finished parallel 'only_cuda_bellman-ford_opt1' execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
		for perc in 0.25 0.5 0.75; do \
				./build/goal_2_bellman-ford_opt1 $$input_filename $(resultfile_opt1) $(outputs_dir) $$num_threads $$perc; \
				echo "> INFO: finished parallel 'goal_2_bellman-ford_opt1' execution on $$input_filename with $$num_threads threads and $$perc percent on device"; \
			done; \
		done; \
	done;

test2:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt2) ]; then \
		touch $(resultfile_opt2); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt2); \
	fi
	echo "-------------------------------------- \n> INFO: starting tests with optimization level 0"
	for input_filename in	./data/inputs/*.bin; do \
		./build/bellman-ford-serial_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir); \
		echo "> INFO: finished serial execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
			./build/only_OMP_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_OMP_bellman-ford_opt2' execution on $$input_filename with $$num_threads threads"; \
		done; \
		for num_processes in 1 2 4 8; do \
			$(mpirunner) -n $$num_processes ./build/only_MPI_bellman-ford_opt2  $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_MPI_bellman-ford_opt2' execution on $$input_filename with $$num_processes processes"; \
		done; \
		for num_threads in 1 2 4 8; do \
			$(mpirunner) -n 2 ./build/goal_1_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt2' execution on $$input_filename with 2 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2 4; do \
			$(mpirunner) -n 4 ./build/goal_1_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt2' execution on $$input_filename with 4 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2; do \
			$(mpirunner) -n 8 ./build/goal_1_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt2' execution on $$input_filename with 8 processes and $$num_threads threads per process"; \
		done; \
		echo "> INFO: finished all parallel executions on $$input_filename\n\n"; \
	done;

test2_cuda:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt2) ]; then \
		touch $(resultfile_opt2); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt2); \
	fi
	for input_filename in	./data/inputs/*.bin; do \
		./build/only_cuda_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir); \
		echo "> INFO: finished parallel 'only_cuda_bellman-ford_opt2' execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
		for perc in 0.25 0.5 0.75; do \
				./build/goal_2_bellman-ford_opt2 $$input_filename $(resultfile_opt2) $(outputs_dir) $$num_threads $$perc; \
				echo "> INFO: finished parallel 'goal_2_bellman-ford_opt2' execution on $$input_filename with $$num_threads threads and $$perc percent on device"; \
			done; \
		done; \
	done;

test3:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt3) ]; then \
		touch $(resultfile_opt3); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt3); \
	fi
	echo "-------------------------------------- \n> INFO: starting tests with optimization level 0"
	for input_filename in	./data/inputs/*.bin; do \
		./build/bellman-ford-serial_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir); \
		echo "> INFO: finished serial execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
			./build/only_OMP_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_OMP_bellman-ford_opt3' execution on $$input_filename with $$num_threads threads"; \
		done; \
		for num_processes in 1 2 4 8; do \
			$(mpirunner) -n $$num_processes ./build/only_MPI_bellman-ford_opt3  $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'only_MPI_bellman-ford_opt3' execution on $$input_filename with $$num_processes processes"; \
		done; \
		for num_threads in 1 2 4 8; do \
			$(mpirunner) -n 2 ./build/goal_1_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt3' execution on $$input_filename with 2 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2 4; do \
			$(mpirunner) -n 4 ./build/goal_1_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt3' execution on $$input_filename with 4 processes and $$num_threads threads per process"; \
		done; \
		for num_threads in 1 2; do \
			$(mpirunner) -n 8 ./build/goal_1_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads; \
			echo "> INFO: finished parallel 'goal_1_bellman-ford_opt3' execution on $$input_filename with 8 processes and $$num_threads threads per process"; \
		done; \
		echo "> INFO: finished all parallel executions on $$input_filename\n\n"; \
	done;

test3_cuda:
	if ! [ -d "./data/outputs" ]; then mkdir "./data/outputs"; fi
	if [ ! -f $(resultfile_opt3) ]; then \
		touch $(resultfile_opt3); \
		echo "threads_num,cuda_threads_num,processes_num,program,vertices_num,density,cuda_grid_size,cuda_block_size,percent_on_device,program_seconds,bf_seconds,output_filename,has_negative_cycles" >> $(resultfile_opt3); \
	fi
	for input_filename in	./data/inputs/*.bin; do \
		./build/only_cuda_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir); \
		echo "> INFO: finished parallel 'only_cuda_bellman-ford_opt3' execution on $$input_filename"; \
		for num_threads in 1 2 4 8 12; do \
		for perc in 0.25 0.5 0.75; do \
				./build/goal_2_bellman-ford_opt3 $$input_filename $(resultfile_opt3) $(outputs_dir) $$num_threads $$perc; \
				echo "> INFO: finished parallel 'goal_2_bellman-ford_opt3' execution on $$input_filename with $$num_threads threads and $$perc percent on device"; \
			done; \
		done; \
	done;

analyse:
	if ! [ -d "./data/analytics" ]; then mkdir "./data/analytics"; fi
	if ! [ -d "./data/plots" ]; then mkdir "./data/plots"; fi
	if ! [ -d "./data/tables" ]; then mkdir "./data/tables"; fi
	python ./src/analysis/main.py


clean: clean_build clean_output

clean_build:
	rm -rf ./Build/*

clean_output:
	rm -rf ./data/*