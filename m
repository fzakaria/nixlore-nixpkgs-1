From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: make deterministic and clean up
Date: Tue, 19 Mar 2024 14:56:30 +0000
Message-ID: <294968.rc1530552404@nixpkgs.nixlore.dev>
In-Reply-To: <294968.rc1530547619@nixpkgs.nixlore.dev>
References: <294968@nixpkgs.nixlore.dev> <294968.rc1530547619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294968#discussion_r1530552404
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/domination/default.nix b/pkgs/games/domination/default.nix
> @@ -83,6 +84,11 @@ in stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  preFixup = ''
> +    # remove extra metadata files for jar files which break patchJavaArchivesHook

Yeah, sorry, I always mix the two words up...
