From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NOT FOR MERGE Ophcrack
Date: Thu, 04 Jul 2024 09:50:11 +0000
Message-ID: <324518.rc1665455104@nixpkgs.nixlore.dev>
In-Reply-To: <324518.patch.34d99c679bbf@nixpkgs.nixlore.dev>
References: <324518@nixpkgs.nixlore.dev> <324518.patch.34d99c679bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324518#discussion_r1665455104
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +
> +  pname = "ophcrack";
> +  version = "3.8.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/ophcrack/files/ophcrack/3.8.0/ophcrack-3.8.0.tar.bz2";

we should use version here
