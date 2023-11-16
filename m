From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Thu, 16 Nov 2023 15:34:51 +0000
Message-ID: <267696.rc1395917385@nixpkgs.nixlore.dev>
In-Reply-To: <267696.r1734748916@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev> <267696.r1734748916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1395917385
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-DDGMprfryWj9Td4PX/j5Fsjm+bGGiDgnCXmm2IhRSMo=";
> +
> +  ldflags = [ "-s" "-w" ];
> +  subPackages = [ "cmd/eigenlayer" ];
> +
> +  doCheck = false;

Please specify in a comment above this line why the tests are disabled.
