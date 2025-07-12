From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{r,s,t}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 18:37:01 +0000
Message-ID: <424631.rc2202865805@nixpkgs.nixlore.dev>
In-Reply-To: <424631.patch.7d571a936cfc@nixpkgs.nixlore.dev>
References: <424631@nixpkgs.nixlore.dev> <424631.patch.7d571a936cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424631#discussion_r2202865805
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuir/package.nix b/pkgs/by-name/tu/tuir/package.nix
> @@ -17,31 +17,28 @@ buildPythonApplication rec {
>      hash = "sha256-VYBtD3Ex6+iIRNvX6jF0b0iPvno41/58xCRydiyssvk=";
>    };
>  
> -  # Tests try to access network
> -  doCheck = false;

This seems to be what fails for darwin now.
