From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Thu, 25 Apr 2024 16:26:35 +0000
Message-ID: <306791.rc1579790050@nixpkgs.nixlore.dev>
In-Reply-To: <306791.rc1579739914@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.rc1579739914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1579790050
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -23,12 +23,14 @@
>  , libvdpau
>  , llvmPackages
>  , lm_sensors
> +, mesa

It's not bootstrapped, I'm using a native (for the build machine) build of Mesa to provide the intel-clc tool that is needed for cross builds.
