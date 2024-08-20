From: "404Wolf" <404Wolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 20 Aug 2024 14:56:53 +0000
Message-ID: <334700.rc1723469405@nixpkgs.nixlore.dev>
In-Reply-To: <334700.rc1722842823@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.rc1722842823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1723469405
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lz4,
> +  fetchFromGitHub,
> +}:
> +let
> +  name = "reSnap";
> +  version = "2.5.2";
> +
> +  src = stdenv.mkDerivation {

Oh, super cool, thanks for showing me this!
