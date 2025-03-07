From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Fri, 07 Mar 2025 15:34:26 +0000
Message-ID: <385040.rc1985273550@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.585b1bbffa5c@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.585b1bbffa5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1985273550
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
> @@ -4,20 +4,21 @@ import ../../make-test-python.nix (
>    let
>      movim = {
>        domain = "movim.local";
> +      port = 8080;

Changes to this file are to make more in line with the new H2O test
