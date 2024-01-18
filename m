From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Thu, 18 Jan 2024 23:08:47 +0000
Message-ID: <281871.rc1458068881@nixpkgs.nixlore.dev>
In-Reply-To: <281871.rc1458044376@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev> <281871.rc1458044376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458068881
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "tachidesk-server";
> +  version = "0.7.0";
> +  revision = 1197;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Suwayomi/Tachidesk-Server/releases/download/v${finalAttrs.version}/Tachidesk-Server-v${finalAttrs.version}-r${toString finalAttrs.revision}.jar";

Indeed, it was quite complicated: I discussed this with the maintainers, and they me that I should keep tachidesk-server at least until the next complete release. However, because of the recent events that happened to Tachiyomi (the android app, that basically got down because of copyright issue), the name has changed quicker than I thought it would.
