From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Thu, 29 May 2025 11:46:26 +0000
Message-ID: <397211.rc2113784809@nixpkgs.nixlore.dev>
In-Reply-To: <397211.rc2112545734@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev> <397211.rc2112545734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#discussion_r2113784809
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
> @@ -55,118 +60,169 @@ let
> [...]
> +    inherit src version;
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    passthru.updateScript = ./update.py;
> +
> +    meta = with lib; {

ok, respinning
