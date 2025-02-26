From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Wed, 26 Feb 2025 08:32:51 +0000
Message-ID: <370955.rc1971150773@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1971150773
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    asciidoctor
> +  ];
> +
> +  buildInputs = [
> +    python3Packages.pyyaml
> +    libedit
> +  ];
> +

consider setting `strictDeps = true;` to ensure that you've added your deps to the correct place (native vs non-native inputs). 
```suggestion

  strictDeps = true;

```
