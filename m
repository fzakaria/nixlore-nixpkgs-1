From: "dephiros" <dephiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Thu, 26 Sep 2024 11:15:34 +0000
Message-ID: <344604.rc1776857968@nixpkgs.nixlore.dev>
In-Reply-To: <344604@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#discussion_r1776857968
X-GitHub-Login: dephiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -8,7 +8,7 @@ let
>    nodeEnv = import ./node-env.nix {
>      inherit (pkgs) stdenv lib python2 runCommand writeTextFile writeShellScript;
>      inherit pkgs nodejs;
> -    libtool = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.cctools or pkgs.darwin.cctools else null;

Is this an API change because of incorrect version of nixpkgs?
