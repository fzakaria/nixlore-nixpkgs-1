From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Sat, 26 Apr 2025 04:40:20 +0000
Message-ID: <401717.c2831839009@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-2831839009
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's the case, then there's not much to change here (other than I'd prefer using `patchelf` over `LD_LIBRARY_PATH`). Most of the closure size comes from things like `imagemagick` and `python3`, even correcting the `opencl-headers` issue wouldn't really solve the closure concerns because it's quite small.
