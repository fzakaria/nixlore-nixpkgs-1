From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-astronaut: 1.0 -> 1.0-unstable-2025-01-05
Date: Mon, 13 Jan 2025 17:50:03 +0000
Message-ID: <372568.rc1913577895@nixpkgs.nixlore.dev>
In-Reply-To: <372568.patch.0f3466491132@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev> <372568.patch.0f3466491132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568#discussion_r1913577895
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-astronaut/default.nix b/pkgs/data/themes/sddm-astronaut/default.nix
> @@ -11,29 +12,35 @@ stdenvNoCC.mkDerivation rec {
>    src = pkgs.fetchFromGitHub {
>      owner = "Keyitdev";
>      repo = "sddm-astronaut-theme";
> -    rev = "48ea0a792711ac0c58cc74f7a03e2e7ba3dc2ac0";
> -    hash = "sha256-kXovz813BS+Mtbk6+nNNdnluwp/7V2e3KJLuIfiWRD0=";
> +    rev = "11c0bf6147bbea466ce2e2b0559e9a9abdbcc7c3";

In that case you should update the version to `1.0-unstable-YYYY-MM-DD` with the date of commit
