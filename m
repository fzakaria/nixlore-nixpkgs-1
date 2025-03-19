From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Wed, 19 Mar 2025 21:05:50 +0000
Message-ID: <389873.rc2004301382@nixpkgs.nixlore.dev>
In-Reply-To: <389873.patch.b26e122b1483@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.patch.b26e122b1483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2004301382
X-GitHub-Login: infinisil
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

Generally lib changes should be done in a separate PR, but I think we can make an exception here.

Make sure you add `LIST` to the docs above though.
