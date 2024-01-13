From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmtiles: init at 1.12.0
Date: Sat, 13 Jan 2024 10:35:53 +0000
Message-ID: <279791.rc1451444525@nixpkgs.nixlore.dev>
In-Reply-To: <279791.patch.250f6d5bbd51@nixpkgs.nixlore.dev>
References: <279791@nixpkgs.nixlore.dev> <279791.patch.250f6d5bbd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279791#discussion_r1451444525
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmtiles/package.nix b/pkgs/by-name/pm/pmtiles/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {
> +  pname = "pmtiles";
> +  version = "1.11.3";

optional: 1.12.0 is out, I'll leave it up to you to decide if you want to do part of this PR or subsequent PR
