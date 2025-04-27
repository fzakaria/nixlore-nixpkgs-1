From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 05:14:37 +0000
Message-ID: <401003.rc2062278303@nixpkgs.nixlore.dev>
In-Reply-To: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2062278303
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      "^v\.(\d+\.\d+\.\d+)$"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Serial Nor/nAND/Eeprom programmeR (based on CH341A)";
> +    homepage = "https://github.com/Droid-Max/SNANDer";
> +    changelog = "https://github.com/Droid-Max/SNANDer/releases";

changelog should point to the specific version if possible
```suggestion
    changelog = "https://github.com/Droid-Max/SNANDer/releases/tag/v.${finalAttrs.version}";
```
