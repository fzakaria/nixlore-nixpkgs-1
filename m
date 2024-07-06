From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Sat, 06 Jul 2024 05:15:51 +0000
Message-ID: <324905.rc1667257717@nixpkgs.nixlore.dev>
In-Reply-To: <324905.rc1667193860@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.rc1667193860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667257717
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  cmake,
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "hello-cpp";
> +  src = ./.;

more specifically, you'll probably want to use https://nix.dev/tutorials/working-with-local-files#union-explicitly-include-files
