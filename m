From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Fri, 05 Jul 2024 22:41:50 +0000
Message-ID: <324905.rc1667193860@nixpkgs.nixlore.dev>
In-Reply-To: <324905.patch.f2603c72fbdd@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.patch.f2603c72fbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667193860
X-GitHub-Login: paparodeo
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

this will include it's own .nix file which is a pattern that is getting eliminated in nixpkgs.
https://github.com/NixOS/nixpkgs/issues/301014
