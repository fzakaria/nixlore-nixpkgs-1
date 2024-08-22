From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 11:17:52 +0000
Message-ID: <330684.rc1726863686@nixpkgs.nixlore.dev>
In-Reply-To: <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1726863686
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    wayland
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "phonetic112";
> +    repo = "wl-clicker";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "0ddi383ilxqm0nvn05asn6m77sgi96fw07np95wx089a97b0mr8y";

use `hash = "sha256-..."`
