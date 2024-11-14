From: "marnas" <marnas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Thu, 14 Nov 2024 16:55:52 +0000
Message-ID: <355458.rc1842587005@nixpkgs.nixlore.dev>
In-Reply-To: <355458.rc1840491795@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.rc1840491795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1842587005
X-GitHub-Login: marnas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "conduktor-ctl";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "conduktor";
> +    repo = "ctl";
> +    rev = "v${version}";

Thank you for the tip!
