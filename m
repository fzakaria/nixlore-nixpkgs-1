From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Fri, 28 Mar 2025 21:44:01 +0000
Message-ID: <368427.rc2019453693@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1988073880@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1988073880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r2019453693
X-GitHub-Login: samfundev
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

I've updated this to use nix-update-script but I'm not 100% the updating is working correctly. The time it takes to build is slowing down my ability to test things, but I'll try to keep testing.
