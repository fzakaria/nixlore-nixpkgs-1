From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: init at 1.2.1
Date: Sat, 16 Mar 2024 17:00:21 +0000
Message-ID: <290455.rc1527201434@nixpkgs.nixlore.dev>
In-Reply-To: <290455.rc1527196382@nixpkgs.nixlore.dev>
References: <290455@nixpkgs.nixlore.dev> <290455.rc1527196382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290455#discussion_r1527201434
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchurl, cups, autoPatchelfHook }:

You did it well in the other PR https://github.com/NixOS/nixpkgs/pull/295600, why not maintaining consistency ?
