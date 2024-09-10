From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-fido2-firmware: init at 2.4.1
Date: Tue, 10 Sep 2024 07:14:05 +0000
Message-ID: <337951.rc1751390345@nixpkgs.nixlore.dev>
In-Reply-To: <337951.patch.77693ec7c3b5@nixpkgs.nixlore.dev>
References: <337951@nixpkgs.nixlore.dev> <337951.patch.77693ec7c3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337951#discussion_r1751390345
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrokey-fido2-firmware/package.nix b/pkgs/by-name/ni/nitrokey-fido2-firmware/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      amerino
> +      kiike
> +      imadnyc
> +    ];
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    ];
    platforms = lib.platforms.unix;
```
