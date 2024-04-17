From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Wed, 17 Apr 2024 13:08:59 +0000
Message-ID: <303872.rc1568818420@nixpkgs.nixlore.dev>
In-Reply-To: <303872.rc1568772091@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.rc1568772091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1568818420
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    fuse
> +    vala
> +    intltool
> +    jansson
> +    curl
> +    python3
> +    libsForQt5.qtwebengine
> +  ];

(also removing them in the derivation inputs at the top of the file)
