From: "SEIAROTg" <SEIAROTg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Thu, 10 Apr 2025 01:07:47 +0000
Message-ID: <366872.rc2036343386@nixpkgs.nixlore.dev>
In-Reply-To: <366872.rc2036339053@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.rc2036339053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r2036343386
X-GitHub-Login: SEIAROTg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  vendorHash = "sha256-ECh0K3G6VAAJihqzzlWaEQclfXa0Wp/eFL16ABa7r+0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

trying to just skip that particular test. will see if that works.
