From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Thu, 20 Mar 2025 00:42:40 +0000
Message-ID: <389873.rc2004556871@nixpkgs.nixlore.dev>
In-Reply-To: <389873.rc2004301382@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.rc2004301382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2004556871
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1872,7 +1872,7 @@ rec {
>      :::
>    */
>    cmakeOptionType = let
> -    types = [ "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL" ];
> +    types = [ "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL" "LIST" ];

Done
