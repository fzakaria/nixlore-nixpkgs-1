From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 17:14:13 +0000
Message-ID: <276158.rc1435656094@nixpkgs.nixlore.dev>
In-Reply-To: <276158.rc1435650246@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.rc1435650246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435656094
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,35 @@
> +{ fetchFromGitHub, buildGoModule, lib, go, makeWrapper }:
> +buildGoModule rec {

this is a formatting nit and for me it's fine either ways, we will have a official for-matter soon :tm:
