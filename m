From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: fix fetchurl hash
Date: Fri, 23 Aug 2024 13:20:53 +0000
Message-ID: <336762.rc1728965147@nixpkgs.nixlore.dev>
In-Reply-To: <336762.patch.29c13e2d0c49@nixpkgs.nixlore.dev>
References: <336762@nixpkgs.nixlore.dev> <336762.patch.29c13e2d0c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336762#discussion_r1728965147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation {
>    src = fetchurl {
>      # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb

That comment is the exact same url as below which makes it kinda useless.
