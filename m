From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ygot: init at 0.30.0
Date: Mon, 07 Apr 2025 17:00:46 +0000
Message-ID: <396432.rc2031653575@nixpkgs.nixlore.dev>
In-Reply-To: <396432.rc2031554062@nixpkgs.nixlore.dev>
References: <396432@nixpkgs.nixlore.dev> <396432.rc2031554062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396432#discussion_r2031653575
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygot/package.nix b/pkgs/by-name/yg/ygot/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

What's the big advantage for finalAtrrs, I've seen a mix of both.

EDIT: https://github.com/NixOS/nixpkgs/issues/315337 Ah cool will do
