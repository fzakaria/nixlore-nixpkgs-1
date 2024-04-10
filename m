From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 10 Apr 2024 01:33:54 +0000
Message-ID: <274052.rc1558647623@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1558647623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/test-build.sh b/pkgs/by-name/dr/draupnir/test-build.sh
> @@ -0,0 +1,20 @@
> [...]
> +  nix-env -e draupnir
> +  nix-env -f . -iA draupnir
> +fi
> +
> +if [ ! -z "$RUN" ]; then
> +  draupnir
> +fi
> +

this likely doesn't need to be included.... generally things like `nix-build -A draupnir` suffices.
