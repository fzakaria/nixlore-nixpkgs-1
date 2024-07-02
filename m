From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 11:46:03 +0000
Message-ID: <322735.rc1662372097@nixpkgs.nixlore.dev>
In-Reply-To: <322735.rc1661920121@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.rc1661920121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1662372097
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Didn't know rec was an "anti-pattern", now I see it. Will change it
