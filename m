From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:00:36 +0000
Message-ID: <330708.rc1749386935@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344732@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749386935
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    libcap
> +    nodejs
> +    npmHooks.npmConfigHook
> +    pkg-config
> +    python3
> +    python3.pkgs.lxml
> +    python3.pkgs.polib
> +    rsync

Why? This pattern is widely used in nixpkgs: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+"++python3.pkgs."&type=code
These only used during the build, not in runtime.
