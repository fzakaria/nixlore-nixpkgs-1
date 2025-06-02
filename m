From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 17:05:26 +0000
Message-ID: <368929.rc2121720104@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r2121720104
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ldk-node";
> +  version = "v0.0.0-20250521132529-9bb381ad38db";
> +
> +  src = fetchFromGitHub {
> +    owner = "getAlby";
> +    repo = "ldk-node";
> +    rev = "v0.0.0-20250521132529-9bb381ad38db";

This revision seems to no longer exist.
