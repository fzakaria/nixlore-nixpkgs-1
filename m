From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammarelay-applet: init at 0.1.4
Date: Sun, 22 Sep 2024 09:21:41 +0000
Message-ID: <343679.rc1770319219@nixpkgs.nixlore.dev>
In-Reply-To: <343679.patch.54bc6d21e504@nixpkgs.nixlore.dev>
References: <343679@nixpkgs.nixlore.dev> <343679.patch.54bc6d21e504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343679#discussion_r1770319219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-applet/package.nix b/pkgs/by-name/wl/wl-gammarelay-applet/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ lib.optionals stdenv.isLinux [
> +
> +      fontconfig
> +    ]
> +    ++
> +      lib.optionals stdenv.isDarwin
> +        [
> +        ];

```suggestion

  buildInputs = [
    fontconfig
  ];
```
