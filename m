From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:41:42 +0000
Message-ID: <286522.rc1478727211@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478631822@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478631822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478727211
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/ktextaddons/default.nix b/pkgs/kde/misc/ktextaddons/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
> +    hash = "sha256-ilLbir+oqdaNLSkfsPi+IGWf14mZh7Tcr98kaNsJF9w=";
> +  };
> +
> +  extraBuildInputs = [qtspeech qttools kxmlgui];
> +

I'm not sure we have a policy on that, but I also don't care enough, changed.
