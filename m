From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 13:47:49 +0000
Message-ID: <408387.rc2100348803@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2100348803
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -368,5 +402,56 @@ in
> [...]
> +          message = "Secure boot is only supported on EFI systems.";
> +        }
> +      ];
> +
> +      boot.loader.limine.enrollConfig = true;
> +      boot.loader.limine.validateChecksums = true;
> +      boot.loader.limine.panicOnChecksumMismatch = true;
> +    })

```suggestion
    })
 
```

just a new line here.
