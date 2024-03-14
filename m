From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Thu, 14 Mar 2024 19:09:48 +0000
Message-ID: <294716.rc1525372394@nixpkgs.nixlore.dev>
In-Reply-To: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1525372394
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +, lib
> +}:
> +
> +pkgs.stdenv.mkDerivation rec {
> +  pname = "mediasynclite";
> +  version = "0.4.2";
> +
> +  src = pkgs.fetchgit {

Use `fetchFromGitHub`, and use upstream repo with patch instead of fork repo.
