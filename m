From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12Packages.python-on-whales fails pydantic dependency check
Date: Sat, 02 Nov 2024 18:19:18 +0000
Message-ID: <353040.c2453079343@nixpkgs.nixlore.dev>
In-Reply-To: <353040@nixpkgs.nixlore.dev>
References: <353040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353040#issuecomment-2453079343
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce this build failure on master branch.
> 
> ```
> nix build github:nixos/nixpkgs/9b1431570776cf269afb38abf03ef7e9345cfa23#python312Packages.python-on-whales --rebuild
> ```

This fails during `nixpkgs-review`, but not during `nix-build`.
