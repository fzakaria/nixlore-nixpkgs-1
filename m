From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Thu, 02 Jan 2025 22:34:54 +0000
Message-ID: <368427.rc1901319827@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1901319827
X-GitHub-Login: Pandapip1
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

Might be worth adding `versionCheckHook`, if GrayJay desktop has a help or version command. See https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
