From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sun, 20 Oct 2024 01:31:28 +0000
Message-ID: <330049.rc1807555337@nixpkgs.nixlore.dev>
In-Reply-To: <330049.rc1807391064@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.rc1807391064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1807555337
X-GitHub-Login: mrene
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

Done
