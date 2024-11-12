From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Tue, 12 Nov 2024 04:01:00 +0000
Message-ID: <355122.rc1837449239@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1837449239
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -1,25 +1,45 @@
> [...]
> +    rev = "0bb2afd3b9baace6981cbb8b4a1c7683c44968b7";
> +    hash = "sha256-+KrnXEJe7ApSuj936T615DaXOV+C2LlRxc213fQI+Q4=";
> +  };
> +
> +  srccadical = fetchFromGitHub {
> +    owner = "arminbiere";
> +    repo = "cadical";
> +    rev = "rel-2.0.0";

Can we reuse cadical from nixpkgs?
