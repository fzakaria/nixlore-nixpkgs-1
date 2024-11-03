From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ultralytics_thop: init at 2.0.8
Date: Sun, 03 Nov 2024 13:03:10 +0000
Message-ID: <344322.rc1826977974@nixpkgs.nixlore.dev>
In-Reply-To: <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev> <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322#discussion_r1826977974
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics_thop/default.nix b/pkgs/development/python-modules/ultralytics_thop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "thop" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Profile PyTorch models for FLOPs and parameters.";

```suggestion
    description = "Profile PyTorch models for FLOPs and parameters";
```

> Not end with a period (or any punctuation for that matter).

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
