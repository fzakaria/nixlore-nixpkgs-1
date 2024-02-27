From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.google-cloud-artifact-registry: 1.11.1 -> 1.11.2
Date: Tue, 27 Feb 2024 08:10:04 +0000
Message-ID: <290961.rc1503801732@nixpkgs.nixlore.dev>
In-Reply-To: <290961.rc1501158895@nixpkgs.nixlore.dev>
References: <290961@nixpkgs.nixlore.dev> <290961.rc1501158895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290961#discussion_r1503801732
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
> @@ -1,27 +1,38 @@
> [...]
>  , grpc-google-iam-v1
> -, lib
> +, proto-plus
> +, protobuf
>  , pytestCheckHook
>  , pythonOlder
> +, setuptools
>  }:

If we start with `lib` the list of inputs can be sorted alphabetically with most editors without additional effort. Also, starting with `lib` is kind of common practice for Python modules here. 

But the maintainer has the last word :wink:
