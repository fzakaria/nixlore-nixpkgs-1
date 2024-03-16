From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: init at 1.2.1
Date: Sat, 16 Mar 2024 16:59:01 +0000
Message-ID: <290455.rc1527201207@nixpkgs.nixlore.dev>
In-Reply-To: <290455.rc1527196382@nixpkgs.nixlore.dev>
References: <290455@nixpkgs.nixlore.dev> <290455.rc1527196382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290455#discussion_r1527201207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchurl, cups, autoPatchelfHook }:

I understand, and that make sense. But since most of the derivation in `nixpkgs` uses one line per parameter, maybe it would be nice to follow the trend.
