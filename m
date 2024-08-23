From: "lklacar" <lklacar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: fix fetchurl hash
Date: Fri, 23 Aug 2024 13:59:26 +0000
Message-ID: <336762.rc1729028237@nixpkgs.nixlore.dev>
In-Reply-To: <336762.rc1728987546@nixpkgs.nixlore.dev>
References: <336762@nixpkgs.nixlore.dev> <336762.rc1728987546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336762#discussion_r1729028237
X-GitHub-Login: lklacar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation {
>    src = fetchurl {
>      # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
>      url = "https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
> -    hash = "sha256-RrObmN21QOm5nk0R2avgCH0ulrfiUIo2PnyYWvQaGVw=";
> +    hash = "sha256-9WHiI2WlsgEhCPkrQoAunmF6lSb2n5RgQJ2+sdnSShM=";

That's a good idea. I'll make a new PR for that.
