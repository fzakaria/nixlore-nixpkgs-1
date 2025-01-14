From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lrclibapi: init at 0.3.1
Date: Tue, 14 Jan 2025 04:15:41 +0000
Message-ID: <373542.rc1914217642@nixpkgs.nixlore.dev>
In-Reply-To: <373542.patch.85861a40e833@nixpkgs.nixlore.dev>
References: <373542@nixpkgs.nixlore.dev> <373542.patch.85861a40e833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373542#discussion_r1914217642
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lrclibapi/default.nix b/pkgs/development/python-modules/lrclibapi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  poetry-core,
> +
> +  # dependencies
> +  requests,
> +
> +  # check deps
> +  vcrpy,
> +  pytestCheckHook,

maybe collapse all this?
