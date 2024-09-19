From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: drop clang integer patch
Date: Thu, 19 Sep 2024 09:14:49 +0000
Message-ID: <342796.c2360453843@nixpkgs.nixlore.dev>
In-Reply-To: <342796@nixpkgs.nixlore.dev>
References: <342796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342796#issuecomment-2360453843
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `withOpenGL ? false`:
> 
> ```shell
> grass> configure: error: *** Unable to locate OpenMP includes.
> ```
> 
> This should fix it:
> 
> ```nix
> lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
> ```

@sikmir , fixed. Please review.
