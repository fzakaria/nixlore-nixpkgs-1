From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Wed, 13 Nov 2024 14:55:24 +0000
Message-ID: <355458.rc1840493534@nixpkgs.nixlore.dev>
In-Reply-To: <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1840493534
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "ctl";
> +    rev = "v${version}";
> +    hash = "sha256-1keo9nL+vC8jYSvKkEyj2ridhKyu7ekyTJTk0/7gTHY=";
> +  };
> +
> +  vendorHash = "sha256-HoIRw72Rxonwozqqz8z+YtZDKIJ6k5pqjf/EQFkhDik=";
> +
> +  # ldflags = [ "-o" "conduktor" ];

the comment can be removed?
