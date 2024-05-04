From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sat, 04 May 2024 13:07:52 +0000
Message-ID: <304812.rc1589983713@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1589983713
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -27,9 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-vRPyrXkXVVhP56n5FVYef8zbIsnnanQSpElmQLZ7mh8=";
>    };
>  
> -  nativeBuildInputs = [ cmake ninja ];

This commit kind of looks broken to what it claims to be. Did you forget to add something to the git index? 
I have the feeling its a bit messed up with what was pushed here.

https://github.com/NixOS/nixpkgs/pull/305974

I assume you wanted to change the override in the mean time tho this code was made before. :slightly_smiling_face:
