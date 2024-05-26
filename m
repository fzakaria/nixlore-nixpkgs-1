From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bilibili-api-python: init
Date: Sun, 26 May 2024 00:04:11 +0000
Message-ID: <314645.rc1614962046@nixpkgs.nixlore.dev>
In-Reply-To: <314645.patch.3c08c1332494@nixpkgs.nixlore.dev>
References: <314645@nixpkgs.nixlore.dev> <314645.patch.3c08c1332494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314645#discussion_r1614962046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcode-terminal/default.nix b/pkgs/development/python-modules/qrcode-terminal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "qrcode_terminal" ];
> +
> +  meta = {
> +    description = "Display QRCode in Terminal";
> +    homepage = "https://github.com/alishtory/qrcode-terminal";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ moraxyc ];

```suggestion
    maintainers = with lib.maintainers; [ moraxyc ];
    mainProgram = "qrcode-terminal-py";
```
