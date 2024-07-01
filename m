From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmpi: init at 1.0.0
Date: Mon, 01 Jul 2024 23:52:39 +0000
Message-ID: <323875.rc1661643701@nixpkgs.nixlore.dev>
In-Reply-To: <323875.patch.7837dcbf6f61@nixpkgs.nixlore.dev>
References: <323875@nixpkgs.nixlore.dev> <323875.patch.7837dcbf6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323875#discussion_r1661643701
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmpi/package.nix b/pkgs/by-name/tm/tmpi/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, tmux
> +, reptyr
> +, autoconf
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tmpi";
> +  version = "1.0.0";

Would `0-unstable-2022-02-22` be a better version given the upstream package does not have any releases?
