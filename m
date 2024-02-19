From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Mon, 19 Feb 2024 18:55:52 +0000
Message-ID: <289983.rc1494933921@nixpkgs.nixlore.dev>
In-Reply-To: <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1494933921
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    homepage = "https://www.infomaniak.com/en/apps/download-kchat";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.vinetos ];
> +    mainProgram = "kchat";
> +
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +

```suggestion
```
