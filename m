From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Thu, 27 Mar 2025 08:31:18 +0000
Message-ID: <393363.rc2015946861@nixpkgs.nixlore.dev>
In-Reply-To: <393363.rc2015845787@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev> <393363.rc2015845787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#discussion_r2015946861
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clean/package.nix b/pkgs/by-name/cl/clean/package.nix
> @@ -1,50 +1,45 @@
> [...]
> -    "format"
> -    "pic"
> -  ];
> -
> -  # clm uses timestamps of dcl, icl, abc and o files to decide what must be rebuild
> -  # and for chroot builds all of the library files will have equal timestamps.  This
> -  # makes clm try to rebuild the library modules (and fail due to absence of write permission
> -  # on the Nix store) every time any file is compiled.

I thought that this was already explained in the header of the corresponding patch. I'd prefer to keep the comment as close to the patch as possible, so I merged it into the header. Better that way or do you rather prefer the comment in the derivation?
