From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: fix build with Qt 6.9
Date: Sun, 04 May 2025 03:07:44 +0000
Message-ID: <403331.rc2072508349@nixpkgs.nixlore.dev>
In-Reply-To: <403331.patch.9f9e373337bf@nixpkgs.nixlore.dev>
References: <403331@nixpkgs.nixlore.dev> <403331.patch.9f9e373337bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403331#discussion_r2072508349
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -37,19 +38,27 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-rbnGSdzPuFdSqWPaKtF3n4oLZ9l+4jX7KtnmcrTvwbs=";
>    };
>  
> -  postPatch =
> -    ''
> -      substituteInPlace CMakeLists.txt \

(Note: this is in the patch now.)
