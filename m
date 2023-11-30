From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Thu, 30 Nov 2023 09:11:28 +0000
Message-ID: <270808.rc1410370754@nixpkgs.nixlore.dev>
In-Reply-To: <270808.patch.6a23eb87d0c2@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev> <270808.patch.6a23eb87d0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#discussion_r1410370754
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "open_clip" ];
> +
> +  meta = with lib; {
> +    description = "An open source implementation of CLIP";
> +    homepage = "https://github.com/mlfoundations/open_clip";
> +    license = licenses.mit;

```suggestion
    license = licenses.asl20;
```
https://github.com/mlfoundations/open_clip/blob/29b90b8dde9125c479c0ddbab477310f665a0435/setup.py#L39
