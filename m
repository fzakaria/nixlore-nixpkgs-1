From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipaste: init at 2.9-Beta2
Date: Fri, 17 May 2024 16:54:55 +0000
Message-ID: <311358.rc1605318199@nixpkgs.nixlore.dev>
In-Reply-To: <311358.patch.9a36d96d6050@nixpkgs.nixlore.dev>
References: <311358@nixpkgs.nixlore.dev> <311358.patch.9a36d96d6050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311358#discussion_r1605318199
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Screenshot tools";
> +    homepage = "https://www.snipaste.com/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ luftmensch-luftmensch ];
> +    mainProgram = "snipaste";
> +    platforms = [ "x86_64-linux" ];

Actually, a small suggestion:
```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
```

[Docs](https://nixos.org/manual/nixpkgs/unstable#sec-meta-sourceProvenance)
