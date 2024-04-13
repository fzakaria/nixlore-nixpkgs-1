From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig-core-c: 0.12.5 -> 0.12.7
Date: Sat, 13 Apr 2024 05:56:21 +0000
Message-ID: <293949.rc1563738637@nixpkgs.nixlore.dev>
In-Reply-To: <293949.patch.e2cd8a7a2b1f@nixpkgs.nixlore.dev>
References: <293949@nixpkgs.nixlore.dev> <293949.patch.e2cd8a7a2b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293949#discussion_r1563738637
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/editorconfig-core-c/default.nix b/pkgs/development/tools/misc/editorconfig-core-c/default.nix
> @@ -1,28 +1,25 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "editorconfig";
> -    repo = "editorconfig-core-c";
> -    rev = "v${version}";
> -    sha256 = "sha256-4p8bomeXtA+zJ3IvWW0UZixdMnjYWYu7yeA6JUwwRb8=";
> +    repo = finalAttrs.pname;

usage of pname is considered anti pattern https://github.com/NixOS/nixpkgs/issues/277994
