.PHONY: install build wheel clean exe exe-mac exe-mac-arm exe-windows exe-linux test

# Install in development mode
install:
	pip install -e .

# Build wheel and source distribution
build wheel:
	python -m build

# Build standalone executable for current platform
exe:
	pyinstaller --onefile --name zoomcheck src/zoomcheck/main.py

# Build for macOS Intel
exe-mac:
	pyinstaller --onefile --name zoomcheck-macos --target-arch x86_64 src/zoomcheck/main.py

# Build for macOS ARM (Apple Silicon)
exe-mac-arm:
	pyinstaller --onefile --name zoomcheck-macos-arm64 --target-arch arm64 src/zoomcheck/main.py

# Build for Windows (run on Windows)
exe-windows:
	pyinstaller --onefile --name zoomcheck-windows src/zoomcheck/main.py

# Build for Linux
exe-linux:
	pyinstaller --onefile --name zoomcheck-linux src/zoomcheck/main.py

# Run the app
run:
	python -m zoomcheck.main

# Run tests
test:
	python -m pytest tests/ -v

# Clean build artifacts
clean:
	rm -rf build/ dist/ *.egg-info src/*.egg-info
	rm -rf __pycache__ src/**/__pycache__
