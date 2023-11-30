From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Thu, 30 Nov 2023 14:49:48 +0000
Message-ID: <270808.rc1410789212@nixpkgs.nixlore.dev>
In-Reply-To: <270808.rc1410371354@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev> <270808.rc1410371354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#discussion_r1410789212
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    regex
> +    sentencepiece
> +    timm
> +    torch
> +    torchvision
> +    tqdm
> +  ];
> +

Tests have been added. The tests require webdataset, which has not been packaged yet. Added a new package for webdataset, along with its corresponding tests. :)
