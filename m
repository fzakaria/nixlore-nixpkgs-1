From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Sun, 31 Mar 2024 14:57:36 +0000
Message-ID: <295452.rc1545710205@nixpkgs.nixlore.dev>
In-Reply-To: <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1545710205
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -0,0 +1,37 @@
> [...]
> +      offset = 0;
> +      mask = ''\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff'';
> +      magicOrExtension = ''\x7fELF....AI\x02'';
> +    };
> +    environment.systemPackages = [ finalPackage ];
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ jopejoe1 ];

```suggestion
  meta.maintainers = with lib.maintainers; [ jopejoe1 atemu ];
```

;)
