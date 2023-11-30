From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Thu, 30 Nov 2023 14:48:27 +0000
Message-ID: <270808.rc1410787317@nixpkgs.nixlore.dev>
In-Reply-To: <270808.rc1410373016@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev> <270808.rc1410373016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#discussion_r1410787317
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests
> +    torch
> +    torchvision
> +    tqdm
> +  ];
> +
> +  pythonImportsCheck = [ "rclip" ];
> +

Tests have been added
