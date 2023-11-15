From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Wed, 15 Nov 2023 18:44:45 +0000
Message-ID: <267696.rc1394639308@nixpkgs.nixlore.dev>
In-Reply-To: <267696.rc1394520187@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev> <267696.rc1394520187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1394639308
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-VO56mMkUVeZN+YJ/cxPyZQ5dGvVDirslH4jhV5hpufQ=";
> +  };
> +
> +  vendorHash = "sha256-DDGMprfryWj9Td4PX/j5Fsjm+bGGiDgnCXmm2IhRSMo=";
> +
> +  ldflags = [ "-s" "-w" ];
> +  subPackages = ["cmd/eigenlayer"];

Added extra spaces (but interesting, cuz my formatter removes them :)
