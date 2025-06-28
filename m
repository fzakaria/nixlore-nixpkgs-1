From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fugashi: 1.3.0 -> 1.5.1
Date: Sat, 28 Jun 2025 20:26:35 +0000
Message-ID: <419894.c3016016913@nixpkgs.nixlore.dev>
In-Reply-To: <419894@nixpkgs.nixlore.dev>
References: <419894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419894#issuecomment-3016016913
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tried to start mokuro and got
>
> ```
> 
> PORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!
> 
> 
> 
> Importing the numpy C-extensions failed. This error can happen for
> 
> many reasons, often due to issues with your setup or how NumPy was
> 
> installed.
> 
> 
> 
> We have compiled some common reasons and troubleshooting tips at:
> 
> 
> 
>     https://numpy.org/devdocs/user/troubleshooting-importerror.html
> 
> 
> 
> Please note and check the following:
> 
> 
> 
>   * The Python version is: Python3.13 from "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13"
> 
>   * The NumPy version is: "2.3.0"
> 
> 
> 
> and make sure that they are the versions you expect.
> 
> Please carefully study the documentation linked above for further help.
> 
> 
> 
> Original error was: No module named 'numpy._core._multiarray_umath'
> 
> 
> 
> 
> 
> The above exception was the direct cause of the following exception:
> 
> 
> 
> Traceback (most recent call last):
> 
>   File "/nix/store/s288kx5hyypg7npjrvr7mis4qrfrx5f9-mokuro-0.2.2/bin/.mokuro-wrapped", line 6, in <module>
> 
>     from mokuro.__main__ import main
> 
>   File "/nix/store/s288kx5hyypg7npjrvr7mis4qrfrx5f9-mokuro-0.2.2/lib/python3.13/site-packages/mokuro/__init__.py", line 3, in <module>
> 
>     from mokuro.manga_page_ocr import MangaPageOcr as MangaPageOcr
> 
>   File "/nix/store/s288kx5hyypg7npjrvr7mis4qrfrx5f9-mokuro-0.2.2/lib/python3.13/site-packages/mokuro/manga_page_ocr.py", line 1, in <module>
> 
>     import cv2
> 
>   File "/nix/store/kpi23hs0qww48dkd3s9vv0r3z56jjhag-opencv-4.11.0/lib/python3.13/site-packages/cv2/__init__.py", line 11, in <module>
> 
>     import numpy
> 
>   File "/nix/store/53bh2pqlqrcmj6zh41q40l2r8d8jdzd9-python3.12-numpy-2.3.0/lib/python3.12/site-packages/numpy/__init__.py", line 117, in <module>
> 
>     raise ImportError(msg) from e
> 
> ImportError: Error importing numpy: you should not try to import numpy from
> 
>         its source directory; please exit the numpy source tree, and relaunch
> 
>         your python interpreter from there.
> 
> ```
~~Oh, I think I specifically built mokuro and tried it after the update and didn't see these errors :/~~

nvm, I mixed up manga-ocr and mokuro, manga-ocr worked though
