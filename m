From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 02 Feb 2024 10:25:51 +0000
Message-ID: <284996.rc1475861026@nixpkgs.nixlore.dev>
In-Reply-To: <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1475861026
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

I suppose these are supported as well, even though they haven't been packaged. Feel free to mark darwin as broken if ofborg complains and you don't want to deal with it.

```suggestion
    platforms = [ "x86_64-linux" "x86_64-linux" "aarch64-darwin" ];
```
