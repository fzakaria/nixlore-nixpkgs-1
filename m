From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 15 Mar 2025 09:03:52 +0000
Message-ID: <368427.rc1996678673@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1988073880@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1988073880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1996678673
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    pango
> +    cairo
> +    udev
> +    libGL
> +    libsecret
> +  ];
> +
> +  passthru.updateScript = gitUpdater { };

Yea, this should be replaced with nix-update-script. Good catch!
