function extract_matlab_data_interactive()
    % This function allows users to select an input file and an output directory interactively.

    % Let the user select the input file
    [file, path] = uigetfile('*.mat', 'Select the input MAT-file');
    if isequal(file, 0)
        disp('No file selected.');
        return;
    end
    inputFile = fullfile(path, file);
    disp(['User selected: ', inputFile]);

    % Let the user select the output directory
    outputDir = uigetdir('', 'Select the output directory');
    if outputDir == 0
        disp('No output directory selected.');
        return;
    end
    disp(['Output directory selected: ', outputDir]);

    % Implement further processing of the input file and saving results to output directory here
    
    % Example: load data and save a new file
    data = load(inputFile);
    % Process data (modify as needed)
    outputFileName = fullfile(outputDir, 'processed_data.mat');
    save(outputFileName, 'data');
    disp(['Processed data saved to: ', outputFileName]);
end