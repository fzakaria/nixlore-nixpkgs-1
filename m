From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 15:24:09 +0000
Message-ID: <375551.rc1923927662@nixpkgs.nixlore.dev>
In-Reply-To: <375551.rc1923914522@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.rc1923914522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1923927662
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hcloud-image.nix b/nixos/modules/virtualisation/hcloud-image.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ../image/file-options.nix
> +  ];
> +
> +  config.system.nixos.tags = [ "hcloud" ];
> +  config.system.build.image = config.system.build.hcloudImage;
> +  config.image.extension = "raw";
> +
> +  config.system.build.hcloudImage = import ../../lib/make-disk-image.nix {

I didn't know! Fixed it. 🙂
