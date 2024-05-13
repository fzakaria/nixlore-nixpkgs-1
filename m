From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stem: patch deprecated test assertions
Date: Mon, 13 May 2024 01:06:58 +0000
Message-ID: <311118.rc1597770854@nixpkgs.nixlore.dev>
In-Reply-To: <311118.patch.d5c1f0dd3001@nixpkgs.nixlore.dev>
References: <311118@nixpkgs.nixlore.dev> <311118.patch.d5c1f0dd3001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311118#discussion_r1597770854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stem/default.nix b/pkgs/development/python-modules/stem/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      hash = "sha256-Oc73Jx31SLzuhT9Iym5HHszKfflKZ+3aky5flXudvmI=";
>    };
>  
> +  patches = [
> +    ./assertRaisesRegexp-to-assertRaisesRegex.patch

maybe use `SubstituteInPlace` instead of doing a giant patch?
