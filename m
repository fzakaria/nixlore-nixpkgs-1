From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: fix PIE hardening
Date: Sat, 11 Jan 2025 23:07:49 +0000
Message-ID: <372768.rc1912286817@nixpkgs.nixlore.dev>
In-Reply-To: <372768.rc1912281709@nixpkgs.nixlore.dev>
References: <372768@nixpkgs.nixlore.dev> <372768.rc1912281709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372768#discussion_r1912286817
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ] ++ lib.optionals withDocumentation [ "devdoc" ];
>  
> +  patches = [
> +    ./fix-pie.patch

Yes. It is not yet merged, so it could disappear if you were to force-push to the PR branch.
