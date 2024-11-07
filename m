From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensuperclone: init at 2.4.1
Date: Thu, 07 Nov 2024 07:32:18 +0000
Message-ID: <279900.rc1832183162@nixpkgs.nixlore.dev>
In-Reply-To: <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev> <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900#discussion_r1832183162
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensuperclone/package.nix b/pkgs/by-name/op/opensuperclone/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtk3
> +    libconfig
> +    libusb1
> +    libusb-compat-0_1
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "GIT_REVISION" "nixpkgs")

```suggestion
    (lib.cmakeFeature "GIT_REVISION" finalAttrs.src.rev)
```
