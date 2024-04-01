From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Mon, 01 Apr 2024 01:08:08 +0000
Message-ID: <290113.rc1545879188@nixpkgs.nixlore.dev>
In-Reply-To: <290113@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1545879188
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preinstall
> +    mkdir -p $out/{bin,usr/share/rainbowcrack}
> +    cp -R *.txt rt* rcrack $out/usr/share/rainbowcrack
> +    cp -R rt* rcrack $out/bin
> +    chmod +x $out/bin/r*
> +    runHook postinstall

```suggestion
    runHook postInstall
```
