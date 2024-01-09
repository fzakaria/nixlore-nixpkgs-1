From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 09 Jan 2024 20:03:44 +0000
Message-ID: <273641.rc1446544057@nixpkgs.nixlore.dev>
In-Reply-To: <273641.r1811898749@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.r1811898749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1446544057
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libsForQt5.qtserialport
> +    libsForQt5.qtmultimedia
> +    libsForQt5.qttools
> +    libsForQt5.qtscript
> +  ];

```suggestion
  buildInputs = with libsForQt5; [
    qtserialport
    qtmultimedia
    qttools
    qtscript
  ];
```
