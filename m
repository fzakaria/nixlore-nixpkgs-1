From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Fri, 11 Oct 2024 02:59:22 +0000
Message-ID: <347778.rc1796360639@nixpkgs.nixlore.dev>
In-Reply-To: <347778.rc1795980950@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev> <347778.rc1795980950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778#discussion_r1796360639
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
> @@ -1,33 +1,46 @@
> [...]
> +let
> +  # latest release version, without "v" prefix and "+commit" build metadata
> +  # semver information:
> +  # https://github.com/peterldowns/nix-search-cli/releases/tag/v0.2%2Bcommit.7d6b4c5
> +  version = "0.2.0";
> +  commit = "7d6b4c5";
> +  srcHash = "sha256-0Zms/QVCUKxILLLJYsaodSW64DJrVr/yB13SnNL8+Wg=";
> +  vendorHash = "sha256-RZuB0aRiMSccPhX30cGKBBEMCSvmC6r53dWaqDYbmyA=";

`nix-update-script` can handle this, see above and https://github.com/Mic92/nix-update/
