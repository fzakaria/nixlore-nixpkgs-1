From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.baize: fix build
Date: Sat, 15 Mar 2025 19:09:10 +0000
Message-ID: <390036.rc1997239212@nixpkgs.nixlore.dev>
In-Reply-To: <390036.rc1996879113@nixpkgs.nixlore.dev>
References: <390036@nixpkgs.nixlore.dev> <390036.rc1996879113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390036#discussion_r1997239212
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage rec {
>      hash = "sha256-vsYt1q8QEDmEXjd8dlzHr85Fz3YAjPowS+oBWYGbG1o=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Then just add a comment explaining to that the patch need to be removed at the next bump (like it is done in https://github.com/NixOS/nixpkgs/pull/385329)
