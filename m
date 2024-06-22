From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Sat, 22 Jun 2024 22:43:38 +0000
Message-ID: <290496.rc1649807753@nixpkgs.nixlore.dev>
In-Reply-To: <290496.rc1647339896@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.rc1647339896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1649807753
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, openssl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ophcrack";
> +  version = "3.8.0";
> +
> +  src = fetchurl {

could this recent expression replace ophcrack-cli?
