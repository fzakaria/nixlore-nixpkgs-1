From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Sat, 01 Feb 2025 13:15:49 +0000
Message-ID: <377421.rc1938274376@nixpkgs.nixlore.dev>
In-Reply-To: <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.patch.d8fbfa958a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1938274376
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://xwax.org";
> +    description = "Digital vinyl on Linux";
> +    mainProgram = "xwax";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ obsoleszenz ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    homepage = "https://xwax.org";
    description = "Digital vinyl on Linux";
    mainProgram = "xwax";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ obsoleszenz ];
    platforms = lib.platforms.linux;
  };
```
