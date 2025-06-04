From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 04 Jun 2025 16:50:34 +0000
Message-ID: <361571.rc2127040498@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2127040498
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +        "cannot:${systemd}/bin/systemctl"
> +        "cannot:${glibc.bin}/bin/ldd"
> +        "cannot:${out}/bin/pihole"
> +      ];
> +    };
> +
> +  meta = {
> +    description = "A black hole for Internet advertisements";

```suggestion
    description = "Black hole for Internet advertisements";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
