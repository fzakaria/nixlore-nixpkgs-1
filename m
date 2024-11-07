From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi: fix build
Date: Thu, 07 Nov 2024 07:43:25 +0000
Message-ID: <354150.rc1832195011@nixpkgs.nixlore.dev>
In-Reply-To: <354150.rc1832163866@nixpkgs.nixlore.dev>
References: <354150@nixpkgs.nixlore.dev> <354150.rc1832163866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354150#discussion_r1832195011
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -22,9 +22,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      semver
> -    protobuf
> +    protobuf4

I tried some options, but they do not seem to work.
If this PR does not meet the standards, I am happy to close this.
We can wait for upstream to support protobuf5 https://github.com/pulumi/pulumi/issues/16828.
