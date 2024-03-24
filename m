From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib60870: init at 2.3.2
Date: Sun, 24 Mar 2024 11:45:17 +0000
Message-ID: <298583.rc1536796026@nixpkgs.nixlore.dev>
In-Reply-To: <298583.rc1536793685@nixpkgs.nixlore.dev>
References: <298583@nixpkgs.nixlore.dev> <298583.rc1536793685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298583#discussion_r1536796026
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib60870/package.nix b/pkgs/by-name/li/lib60870/package.nix
> @@ -0,0 +1,30 @@
> +{ cmake
> +, lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +stdenv.mkDerivation {

Thanks. Addressed in 1a4591f71467ef88dedd2a7f7ba246abd185f1dd
