From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Mon, 10 Mar 2025 07:50:59 +0000
Message-ID: <355111.rc1986764614@nixpkgs.nixlore.dev>
In-Reply-To: <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.patch.a91bb2b5cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1986764614
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    bash
> +  ];
> +
> +  # See https://github.com/amazonlinux/amazon-ec2-net-utils/blob/v2.5.4/GNUmakefile#L26-L37.
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
