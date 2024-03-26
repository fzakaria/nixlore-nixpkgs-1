From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Ogen package
Date: Tue, 26 Mar 2024 17:19:12 +0000
Message-ID: <299164.rc1539770496@nixpkgs.nixlore.dev>
In-Reply-To: <299164.patch.360e95fb4803@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev> <299164.patch.360e95fb4803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164#discussion_r1539770496
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ogen/default.nix b/pkgs/tools/networking/ogen/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = pkgs.fetchFromGitHub {
> +    owner = "ogen-go";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-wIcxICfBY5YHVqKHtHd2wzcaDmkzgp7eD6zEvnsRaIU=";
> +  };
> +
> +  vendorHash = "sha256-EL8FcAnDMekHBIDRdGqQO4JNESjGC7MQ5aUcDkRqrbg=";

Another mismatch:

```
         specified: sha256-EL8FcAnDMekHBIDRdGqQO4JNESjGC7MQ5aUcDkRqrbg=
            got:    sha256-kHfp77jKPBt+EKAc52nXdqR4TJ3OVj7mqo4vfv2XelQ=
```
