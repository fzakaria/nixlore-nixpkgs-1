From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Wed, 12 Mar 2025 23:25:03 +0000
Message-ID: <385730.rc1992424757@nixpkgs.nixlore.dev>
In-Reply-To: <385730.rc1980168338@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.rc1980168338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r1992424757
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus/package.nix b/pkgs/by-name/xe/xeus/package.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation rec {

Will do!

For the `src = fetchFromGitHub` block, is the preferred syntax:
1. ```
    repo = pname;
    tag = version;
    ```
or

2. ```
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
    ```

?

(I'm pushing up with version 1 for now.)
