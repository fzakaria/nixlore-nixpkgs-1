From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sat, 10 Feb 2024 13:34:19 +0000
Message-ID: <286124.rc1485111448@nixpkgs.nixlore.dev>
In-Reply-To: <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1485111448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -17,8 +23,34 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/${owner}/${name}/commit/a1e222308119b3251f00b42e1ddff74a385d4249.patch";
> +      sha256 = "sha256-eiF0A4IqJrrvXxjBYtltuVNpxQDv/iQPO+K7Y8hWBGg=";
> +    })
> +  ];
> +
>    meta = with lib; {
> -    homepage = "http://brain-dump.org/projects/abduco";
> +    homepage = "http://brain-dump.org/projects/${name}";

With this change reviewers can no longer click on the link
