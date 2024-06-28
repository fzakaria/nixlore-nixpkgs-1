From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunapnr: init at 0.1.6
Date: Fri, 28 Jun 2024 13:33:09 +0000
Message-ID: <323156.rc1658753789@nixpkgs.nixlore.dev>
In-Reply-To: <323156.patch.5f626a0077ca@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev> <323156.patch.5f626a0077ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156#discussion_r1658753789
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunapnr/package.nix b/pkgs/by-name/lu/lunapnr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "0.1.6";
> +
> +  tinysvgpp = fetchFromBitbucket {
> +    owner = "trcwm";
> +    repo = "tinysvgpp";
> +    rev = "2589ed";
> +    hash = "sha256-VmD1NJUPUET1LMHn6IPTLaSJ0HEk/Q158xT0+3R9LFc=";
> +  };

This exists as a submodule within the LunaPnR repo, but even with `fetchSubmodules = true`, it is not being fetched (maybe because of different vendors?)
