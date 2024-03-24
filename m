From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib60870: init at 2.3.2
Date: Sun, 24 Mar 2024 11:26:49 +0000
Message-ID: <298583.rc1536793046@nixpkgs.nixlore.dev>
In-Reply-To: <298583.rc1536786640@nixpkgs.nixlore.dev>
References: <298583@nixpkgs.nixlore.dev> <298583.rc1536786640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298583#discussion_r1536793046
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib60870/package.nix b/pkgs/by-name/li/lib60870/package.nix
> @@ -0,0 +1,28 @@
> +{ cmake
> +, lib
> +, stdenv
> +, fetchzip
> +}:
> +stdenv.mkDerivation {
> +  pname = "lib60870";
> +  version = "2.3.1";

Thanks. Addressed in e1370a466ca9174fe8ba5f699321d4db48dfefb4
