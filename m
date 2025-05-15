From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magika: 0.6.1 -> 0.6.2
Date: Thu, 15 May 2025 14:38:50 +0000
Message-ID: <406805.r2843982120@nixpkgs.nixlore.dev>
In-Reply-To: <406805@nixpkgs.nixlore.dev>
References: <406805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406805#pullrequestreview-2843982120
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not run:
```
[nix-shell:~/.cache/nixpkgs-review/pr-406805]$ magika results/magika-x86_64-linux/bin/magika                                                                                                                                                  
Traceback (most recent call last):                                                                                                                                                                                                            
  File "/nix/store/wjsdvphg822bifxpj69xwg9qhfpwfvh5-python3.13-numpy-2.2.5/lib/python3.13/site-packages/numpy/_core/__init__.py", line 23, in <module>                                                                                        
    from . import multiarray                                                                                                                                                                                                                  
  File "/nix/store/wjsdvphg822bifxpj69xwg9qhfpwfvh5-python3.13-numpy-2.2.5/lib/python3.13/site-packages/numpy/_core/multiarray.py", line 10, in <module>                                                                                      
    from . import overrides
  File "/nix/store/wjsdvphg822bifxpj69xwg9qhfpwfvh5-python3.13-numpy-2.2.5/lib/python3.13/site-packages/numpy/_core/overrides.py", line 7, in <module>
    from numpy._core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy._core._multiarray_umath'
```
