From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 29 Oct 2024 13:02:49 +0000
Message-ID: <350379.rc1820754709@nixpkgs.nixlore.dev>
In-Reply-To: <350379.patch.4ba06b6a1b94@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev> <350379.patch.4ba06b6a1b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#discussion_r1820754709
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36631,6 +36631,30 @@ with pkgs;
> [...]
> +
> +  factorio_1-demo = factorio-demo;
> +
> +  # there is no factorio_2-demo
> +
> +  factorio-space-age = factorio.override { releaseType = "expansion"; };
> +
> +  factorio-space-age-experimental = factorio.override { releaseType = "expansion"; experimental = true; };

oh I need to pass versionsJson here as well
