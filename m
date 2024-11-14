From: "marnas" <marnas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Thu, 14 Nov 2024 17:14:35 +0000
Message-ID: <355458.rc1842613595@nixpkgs.nixlore.dev>
In-Reply-To: <355458.rc1842555850@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.rc1842555850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1842613595
X-GitHub-Login: marnas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-1keo9nL+vC8jYSvKkEyj2ridhKyu7ekyTJTk0/7gTHY=";
> +  };
> +
> +  vendorHash = "sha256-HoIRw72Rxonwozqqz8z+YtZDKIJ6k5pqjf/EQFkhDik=";
> +
> +  # ldflags = [ "-o" "conduktor" ];
> +
> +  doCheck = false;

Thank you for noticing, this was actually forgotten after some testing and has now been removed
