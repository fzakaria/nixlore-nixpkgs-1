From: "0nyr" <0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfannots2json: init at 1.0.16
Date: Tue, 30 Jan 2024 07:56:12 +0000
Message-ID: <284847.rc1470727586@nixpkgs.nixlore.dev>
In-Reply-To: <284847.rc1470410646@nixpkgs.nixlore.dev>
References: <284847@nixpkgs.nixlore.dev> <284847.rc1470410646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284847#discussion_r1470727586
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

Ok, thanks for the review.
