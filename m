From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Mon, 04 Dec 2023 13:01:22 +0000
Message-ID: <271503.rc1413840899@nixpkgs.nixlore.dev>
In-Reply-To: <271503.patch.e1967c9212df@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.patch.e1967c9212df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1413840899
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {

One commit per package, in topological (dependencies before dependents) order.
