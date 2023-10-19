From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Thu, 19 Oct 2023 06:01:40 +0000
Message-ID: <261544.rc1364956285@nixpkgs.nixlore.dev>
In-Reply-To: <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1364956285
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -375,7 +372,7 @@ in
>  
>      # Munin is hardcoded to use DejaVu Mono and the graphs come out wrong if
>      # it's not available.
> -    fonts.packages = [ pkgs.dejavu_fonts ];
> +    fonts.fonts = [ pkgs.dejavu_fonts ];  # fonts.packages in unstable, but fonts.fonts in 2305

Unrelated change. Please put in a separate commit. (Same PR is fine.)
