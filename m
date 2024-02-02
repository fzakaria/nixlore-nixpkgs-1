From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 02 Feb 2024 10:21:41 +0000
Message-ID: <284996.rc1475855795@nixpkgs.nixlore.dev>
In-Reply-To: <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1475855795
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ondsel/package.nix b/pkgs/by-name/on/ondsel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    '';
> +
> +
> +  meta = with lib; {
> +    description = "An engineering suite with an open-source heart (Solo version)";
> +    homepage = "https://www.ondsel.com";
> +    license = licenses.lgpl2Plus;
> +    platforms = [ "x86_64-linux" ];

> If this package needs a maintainer to be merged, I could do that.

I think that would be a good idea. Are you in the maintainers list?

```suggestion
    platforms = [ "x86_64-linux" ];
    maintainers = with maintainers; [ b-eyselein ];
    mainProgram = "ondsel";
```
