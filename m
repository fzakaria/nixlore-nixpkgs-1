From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Wed, 20 Dec 2023 10:42:37 +0000
Message-ID: <272092.rc1432551397@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1431381162@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1431381162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1432551397
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkclipblock/package.nix b/pkgs/by-name/gt/gtkclipblock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "A hack to prevent GTK programs from interacting with the primary clipboard";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ uartman ];
> +    platforms = platforms.unix;

If the latter

```suggestion
    platforms = [ "x86_64-linux" ];
```
