From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: 10.0.8 -> 10.0.9
Date: Wed, 10 Jan 2024 19:27:40 +0000
Message-ID: <275934.rc1447856270@nixpkgs.nixlore.dev>
In-Reply-To: <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
References: <275934@nixpkgs.nixlore.dev> <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275934#discussion_r1447856270
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -1,101 +1,100 @@
> [...]
> +        Pharo's goal is to deliver a clean, innovative, free open-source
> +        Smalltalk-inspired environment. By providing a stable and small core
> +        system, excellent dev tools, and maintained releases, Pharo is an
> +        attractive platform to build and deploy mission critical applications.
> +      '';
> +      mainProgram = "pharo";
> +      maintainers = with lib.maintainers; [ suhr ];
> +      platforms = lib.platforms.linux;

actually only x86-64 is supported due to the bootstrap binaries line 27
