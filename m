From: "urocylus" <urocylus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 15:29:52 +0000
Message-ID: <330684.rc1727356948@nixpkgs.nixlore.dev>
In-Reply-To: <330684.rc1727217357@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.rc1727217357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1727356948
X-GitHub-Login: urocylus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wayland
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "phonetic112";
> +    repo = "wl-clicker";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-0ddi383ilxqm0nvn05asn6m77sgi96fw07np95wx089a97b0mr8y";

that's okay, i should've read up on it further. adjusted.
