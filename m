From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 07:06:00 +0000
Message-ID: <288895.rc1546033351@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1546015460@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1546015460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546033351
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/{bin,share/rainbowcrack}
> +    cp -R *.txt $out/share/rainbowcrack
> +    cp -R rt* rcrack $out/bin
> +    chmod +x $out/bin/*
> +    runHook postinstall
> +  '';
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```
    If there is no upstream license, meta.license should default to lib.licenses.unfree.
    If in doubt, try to contact the upstream developers for clarification.
```
