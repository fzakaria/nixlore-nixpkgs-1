From: "ErinvanderVeen" <ErinvanderVeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Thu, 27 Mar 2025 07:41:27 +0000
Message-ID: <393363.rc2015845787@nixpkgs.nixlore.dev>
In-Reply-To: <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev> <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#discussion_r2015845787
X-GitHub-Login: ErinvanderVeen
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

I'd like to keep these comments in if possible, the magic that we need to do for Clean is a little strange.
