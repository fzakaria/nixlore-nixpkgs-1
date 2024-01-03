From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Wed, 03 Jan 2024 18:33:18 +0000
Message-ID: <278225.rc1440786958@nixpkgs.nixlore.dev>
In-Reply-To: <278225.r1802868906@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.r1802868906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1440786958
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/next.nix b/pkgs/data/fonts/fira-math/next.nix
> @@ -0,0 +1,32 @@
> +{ fetchFromGitHub, fira-math, python3 }:
> +
> +fira-math.overrideAttrs (oldAttrs: {
> +  pname = oldAttrs.pname + "-next";
> +  version = "unstable-2023-10-09";

Although old, there is a previous version, so according to the [README](https://github.com/NixOS/nixpkgs/tree/81837893610744bdcb42a1b4a8811c50cca63122/pkgs#package-naming) the version scheme should be `0.3.4-unstable-${date}`
