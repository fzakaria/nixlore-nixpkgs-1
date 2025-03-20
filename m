From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 18:51:02 +0000
Message-ID: <385040.rc2006259326@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.585b1bbffa5c@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.585b1bbffa5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006259326
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
> @@ -0,0 +1,115 @@
> +{ lib, ... }:

This whole file is now a diff, largely in a separate commit, since @SuperSandro2000 requested all tests be migrated to the new `runTest`
