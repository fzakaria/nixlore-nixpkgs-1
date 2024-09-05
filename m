From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Thu, 05 Sep 2024 15:50:53 +0000
Message-ID: <339782.rc1745796893@nixpkgs.nixlore.dev>
In-Reply-To: <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1745796893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, pkg-config, dtc, openssl }:

Some of these don't seem to be used.
