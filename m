From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 10:00:40 +0000
Message-ID: <291913.rc1510228486@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510228486
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.section.md b/nixos/doc/manual/release-notes/rl-2009.section.md
> @@ -460,7 +460,7 @@ When upgrading from a previous release, please be aware of the following incompa
>  
>  - `udpt` experienced a complete rewrite from C++ to rust. The configuration format changed from ini to toml. The new configuration documentation can be found at [the official website](https://naim94a.github.io/udpt/config.html) and example configuration is packaged in `${udpt}/share/udpt/udpt.toml`.
>  
> -- We now have a unified [services.xserver.displayManager.autoLogin](options.html#opt-services.xserver.displayManager.autoLogin) option interface to be used for every display-manager in NixOS.
> +- We now have a unified [services.xserver.displayManager.autoLogin](options.html#opt-services.displayManager.autoLogin) option interface to be used for every display-manager in NixOS.

I don't think old release notes should be changed?
