From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 02 Apr 2024 10:16:36 +0000
Message-ID: <300901.rc1547562829@nixpkgs.nixlore.dev>
In-Reply-To: <300901.rc1547519096@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev> <300901.rc1547519096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#discussion_r1547562829
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
> @@ -166,6 +166,10 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  postInstall = ''
> +    rm $out/LICENSE.txt

You're right.
I've changed that!
