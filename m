From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sat, 19 Oct 2024 15:49:01 +0000
Message-ID: <330049.rc1807391064@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1807391064
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # See the official readme for a list of optional flags:
> +  # https://github.com/cyring/CoreFreq/blob/master/README.md
> +  extraFlags ? [ ],
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "corefreq";
> +  version = "1.98.0";

Could you bump this to 1.98.4 for compatibility with Linux 6.11?
