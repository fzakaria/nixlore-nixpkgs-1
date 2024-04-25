From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Thu, 25 Apr 2024 15:49:55 +0000
Message-ID: <306791.rc1579739914@nixpkgs.nixlore.dev>
In-Reply-To: <306791.patch.1e443beb3058@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.patch.1e443beb3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1579739914
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -23,12 +23,14 @@
>  , libvdpau
>  , llvmPackages
>  , lm_sensors
> +, mesa

what's the effect of this here? is mesa bootstrapped with mesa?
