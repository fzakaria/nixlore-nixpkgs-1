From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ultralytics_thop: init at 2.0.8
Date: Sun, 03 Nov 2024 13:06:18 +0000
Message-ID: <344322.rc1826978629@nixpkgs.nixlore.dev>
In-Reply-To: <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev> <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322#discussion_r1826978629
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics_thop/default.nix b/pkgs/development/python-modules/ultralytics_thop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonImportsCheck = [ "thop" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Profile PyTorch models for FLOPs and parameters.";
> +    homepage = "https://github.com/ultralytics/thop";
> +    licenses = with licenses; [ agpl3 ];

```suggestion
    licenses = licenses.agpl3Plus;
```
https://github.com/ultralytics/thop/blob/87f13d1b7bb706c403d8b7ca87a05ad8c9d1ffca/pyproject.toml#L45
