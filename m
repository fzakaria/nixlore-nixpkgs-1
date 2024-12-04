From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mtcnn: 0.1.1 -> 1.0.0; fix build
Date: Wed, 04 Dec 2024 12:44:05 +0000
Message-ID: <361156.rc1869426691@nixpkgs.nixlore.dev>
In-Reply-To: <361156.patch.62478f38fd57@nixpkgs.nixlore.dev>
References: <361156@nixpkgs.nixlore.dev> <361156.patch.62478f38fd57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361156#discussion_r1869426691
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -2,50 +2,57 @@
> [...]
> +    keras
> +    pytestCheckHook
> +  ];
>  
>    meta = {
>      description = "MTCNN face detection implementation for TensorFlow";
>      homepage = "https://github.com/ipazc/mtcnn";
> +    changelog = "https://github.com/ipazc/mtcnn/releases/tag/v1.0.0";

```suggestion
    changelog = "https://github.com/ipazc/mtcnn/releases/tag/v${version}";
```
