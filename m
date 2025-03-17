From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Mon, 17 Mar 2025 16:30:43 +0000
Message-ID: <389089.rc1999171403@nixpkgs.nixlore.dev>
In-Reply-To: <389089.rc1993006906@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.rc1993006906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1999171403
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
> +    export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
> +    echo "HOME: \$HOME"
> +    echo "PWD: \$(pwd)"
> +    echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
> +    exec $out/bin/etterna-unwrapped "\$@"
> +    EOF
> +    chmod +x $out/bin/etterna

Didn't see the [issue](https://github.com/etternagame/etterna/issues/651) and Nix-related PR upstream until now. I'm fine with this being merged as-is and might contribute to `etterna` later on my own time.
