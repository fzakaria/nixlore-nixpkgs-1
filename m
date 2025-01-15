From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 15 Jan 2025 15:57:00 +0000
Message-ID: <373425.rc1916918093@nixpkgs.nixlore.dev>
In-Reply-To: <373425.r2553188294@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.r2553188294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1916918093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -370,7 +370,7 @@ mapAliases ({
>    mir_eval = mir-eval; # added 2024-01-07
>    mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
>    mistune_2_0 = mistune; # added 2022-08-12
> -  mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-rs"; # added 2023-11-06
> +  mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-linux and mitmproxy-macos"; # added 2023-11-06

We can probably add mitmproxy-rs here
