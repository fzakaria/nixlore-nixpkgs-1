From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 02:07:36 +0000
Message-ID: <330049.rc1692404275@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1692404275
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -541,6 +541,8 @@ in {
>  
>      turbostat = callPackage ../os-specific/linux/turbostat { };
>  
> +    corefreq = callPackage ../os-specific/linux/corefreq { };

Strange, can't it be sent to by-name?
