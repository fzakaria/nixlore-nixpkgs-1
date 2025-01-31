From: "harryaskham" <harryaskham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.tensile: bypass warning from cc-wrapper
Date: Fri, 31 Jan 2025 01:51:19 +0000
Message-ID: <377629.c2626116867@nixpkgs.nixlore.dev>
In-Reply-To: <377629@nixpkgs.nixlore.dev>
References: <377629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377629#issuecomment-2626116867
X-GitHub-Login: harryaskham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a long while debugging this myself I was relieved to see a <24h pull request :) is this expected to solve the:
```
rocblas> make[2]: *** [library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/build.make:94: Tensile/library/TensileLibrary.dat] Error 255                                            
rocblas> make[1]: *** [CMakeFiles/Makefile2:270: library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/all] Error 2                                                                  
rocblas> make: *** [Makefile:156: all] Error 2       
```
issue? If so, just a case of waiting a day or two for Hydra? Cheers
