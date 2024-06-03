From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Mon, 03 Jun 2024 10:46:00 +0000
Message-ID: <316730.rc1624211117@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1623665540@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1623665540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1624211117
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,61 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  gawk,
> +  help2man,
> +  libssh2,

Adapted; thanks for the hint, I started with `nixd`, but they currently issues too many warnings (mainly bindings escaping `with` statements), which is why I might have overlooked this one. Waiting for `2.2.0` which adds support for suppression to land in unstable…
