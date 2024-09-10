From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: init at 1.4.1
Date: Tue, 10 Sep 2024 14:10:05 +0000
Message-ID: <335762.rc1752061280@nixpkgs.nixlore.dev>
In-Reply-To: <335762.patch.25ff73017d92@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev> <335762.patch.25ff73017d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762#discussion_r1752061280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "ogen";
> +  version = "1.3.0";

Please update to 1.4.0 😔
