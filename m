From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govers: migrate to buildGoModule
Date: Sat, 08 Jun 2024 11:36:53 +0000
Message-ID: <318229.rc1632028735@nixpkgs.nixlore.dev>
In-Reply-To: <318229.rc1632026029@nixpkgs.nixlore.dev>
References: <318229@nixpkgs.nixlore.dev> <318229.rc1632026029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318229#discussion_r1632028735
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/govers/package.nix b/pkgs/by-name/go/govers/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule {
> +  pname = "govers";
> +  version = "unstable-2016-06-23";

Applied changes!
