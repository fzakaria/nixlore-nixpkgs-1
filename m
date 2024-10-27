From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: split man into man output, add documentation as doc
Date: Sun, 27 Oct 2024 18:10:39 +0000
Message-ID: <351724.rc1818153103@nixpkgs.nixlore.dev>
In-Reply-To: <351724.patch.83d5162279d8@nixpkgs.nixlore.dev>
References: <351724@nixpkgs.nixlore.dev> <351724.patch.83d5162279d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351724#discussion_r1818153103
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -58,6 +62,10 @@ stdenv.mkDerivation rec {
>  
>    # Test for features which may not be available at compile time
>    preBuild = ''
> +    mkdir -p $doc/share/doc

These should be in `postInstall`
