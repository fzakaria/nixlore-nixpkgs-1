From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Thu, 18 Apr 2024 19:25:01 +0000
Message-ID: <304204.rc1571258332@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1569958810@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1569958810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1571258332
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -128,9 +126,9 @@ in stdenv.mkDerivation rec {
>        that matches a computed test input, including setting up files, pipes,
>        environment variables, and passing command line arguments.
>      '';
> -    homepage = "https://klee.github.io/";
> +    homepage = "https://github.com/klee/klee";

Oh, though would most people need to know the GitHub or would they want to visit the website for finding info on klee?
