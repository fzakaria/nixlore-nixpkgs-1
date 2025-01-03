From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Fri, 03 Jan 2025 14:33:27 +0000
Message-ID: <368427.rc1901840324@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1901319827@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1901319827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1901840324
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

Grayjay doesn't seem to have help or version. There is a file called AppVersion.json but that doesn't seem to have been updated for version 3 because it still says version 2.
