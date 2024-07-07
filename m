From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Sun, 07 Jul 2024 11:30:33 +0000
Message-ID: <324905.rc1667673143@nixpkgs.nixlore.dev>
In-Reply-To: <324905.rc1667193860@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.rc1667193860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667673143
X-GitHub-Login: pwaller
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

 Done (but by moving into its own src directory) https://github.com/NixOS/nixpkgs/pull/324905#issuecomment-2212398589
