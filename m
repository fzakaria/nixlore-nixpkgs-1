From: "piqoni" <piqoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hn-text: init at 0.1.4
Date: Thu, 06 Jun 2024 10:48:05 +0000
Message-ID: <316883.rc1629276644@nixpkgs.nixlore.dev>
In-Reply-To: <316883.patch.069a42726adc@nixpkgs.nixlore.dev>
References: <316883@nixpkgs.nixlore.dev> <316883.patch.069a42726adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316883#discussion_r1629276644
X-GitHub-Login: piqoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hn/hn-text/package.nix b/pkgs/by-name/hn/hn-text/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "hn-text";
> +  version = "0.1.0";

just letting you know that latest version is 0.1.2 which has some important bugfixes :)
