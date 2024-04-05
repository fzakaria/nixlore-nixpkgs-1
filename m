From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makima: init at 0.4.3
Date: Fri, 05 Apr 2024 10:08:55 +0000
Message-ID: <297604.rc1553327319@nixpkgs.nixlore.dev>
In-Reply-To: <297604.patch.ab99d42c25da@nixpkgs.nixlore.dev>
References: <297604@nixpkgs.nixlore.dev> <297604.patch.ab99d42c25da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297604#discussion_r1553327319
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makima/package.nix b/pkgs/by-name/ma/makima/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ udev ];
> +
> +  meta = with lib; {
> +    description = "Linux daemon to remap and create macros for keyboards, mice and controllers";
> +    homepage = "https://github.com/cyber-sushi/makima";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    mainProgram = "makima";

```suggestion
    mainProgram = "makima";
    platforms = platforms.linux;
```

Since it's targeting linux
