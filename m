From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 04 Jan 2025 13:44:41 +0000
Message-ID: <368427.rc1903102054@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1901319101@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1901319101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1903102054
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    cairo
> +    udev
> +    alsa-lib
> +    mesa
> +    libGL
> +    libsecret
> +  ];
> +

nix-update-script doesn't seem to work with fetchgit, so I added gitUpdater instead.
