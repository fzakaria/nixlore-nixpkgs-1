From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libitl: init at 0.1.8
Date: Tue, 28 May 2024 16:35:53 +0000
Message-ID: <314794.rc1617602226@nixpkgs.nixlore.dev>
In-Reply-To: <314794.rc1615133994@nixpkgs.nixlore.dev>
References: <314794@nixpkgs.nixlore.dev> <314794.rc1615133994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314794#discussion_r1617602226
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libitl/package.nix b/pkgs/by-name/li/libitl/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:

A matter of preference. This is notation is used pretty much everywhere in Nixpkgs. You can also use `nixfmt-rfc-style` to automatically format Nix code, this formatter has a slightly different approach for listing function arguments.
