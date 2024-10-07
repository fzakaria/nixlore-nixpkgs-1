From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: 2.7.0 -> 2.7.1
Date: Mon, 07 Oct 2024 14:02:55 +0000
Message-ID: <346322.rc1790290505@nixpkgs.nixlore.dev>
In-Reply-To: <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
References: <346322@nixpkgs.nixlore.dev> <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346322#discussion_r1790290505
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -15,22 +16,22 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-d9GDWp8CGIjeprWf4TtchVd36gmo36HBRkBOLaRXbpo=";
> +    hash = "sha256-mp1xo6ooYm21s6FYcegQdsHmVgH81usV9IfIM0GM7lc=";
>    };
>  
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools-scm ];

```suggestion
  build-system = [
    setuptools
    setuptools-scm
  ];
```
