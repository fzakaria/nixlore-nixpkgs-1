From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sat, 25 May 2024 05:22:16 +0000
Message-ID: <307444.rc1614358887@nixpkgs.nixlore.dev>
In-Reply-To: <307444@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1614358887
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "A modified web browser that helps in responsive web development";
> +    mainProgram = "responsively-desktop";
> +    homepage = "https://responsively.app/";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ kashw2 ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
