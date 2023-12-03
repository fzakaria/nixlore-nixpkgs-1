From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sun, 03 Dec 2023 21:44:07 +0000
Message-ID: <269358.c1837609345@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1837609345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-269358-1]$ ./results/linien-gui/bin/linien
Traceback (most recent call last):
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/core/overrides.py", line 8, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/__init__.py", line 130, in <module>
    from numpy.__config__ import show as show_config
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/__config__.py", line 4, in <module>
    from numpy.core._multiarray_umath import (
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/core/__init__.py", line 50, in <module>
    raise ImportError(msg)
ImportError:

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.11 from "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python3.11"
  * The NumPy version is: "1.26.1"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'


The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0/bin/.linien-wrapped", line 6, in <module>
    from linien_gui.app import run_application
  File "/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0/lib/python3.11/site-packages/linien_gui/app.py", line 26, in <module>
    from linien_gui.ui.device_manager import DeviceManager
  File "/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0/lib/python3.11/site-packages/linien_gui/ui/device_manager.py", line 21, in <module>
    from linien_gui.dialogs import (
  File "/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0/lib/python3.11/site-packages/linien_gui/dialogs.py", line 29, in <module>
    from pyqtgraph import QtCore
  File "/nix/store/qfg5vl5c7dbkp27hslaj307m36mk8x0x-python3.11-pyqtgraph-0.13.3/lib/python3.11/site-packages/pyqtgraph/__init__.py", line 14, in <module>
    import numpy  # # pyqtgraph requires numpy
    ^^^^^^^^^^^^
  File "/nix/store/kcx6gnm85y267954i0a05r90g4n0cahd-python3.10-numpy-1.26.1/lib/python3.10/site-packages/numpy/__init__.py", line 135, in <module>
    raise ImportError(msg) from e
ImportError: Error importing numpy: you should not try to import numpy from
        its source directory; please exit the numpy source tree, and relaunch
        your python interpreter from there.
```
