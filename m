From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: build from source
Date: Fri, 28 Mar 2025 21:09:32 +0000
Message-ID: <392141.rc2019385009@nixpkgs.nixlore.dev>
In-Reply-To: <392141.patch.6adbdf8fc1c7@nixpkgs.nixlore.dev>
References: <392141@nixpkgs.nixlore.dev> <392141.patch.6adbdf8fc1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392141#discussion_r2019385009
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -1,38 +1,112 @@
> [...]
> +  libsoup_2_4,
> +  openssl,
> +  pango,
> +  cairo,
> +  pixman,
> +  protobuf,
> +  perl,
> +  makeWrapper,

Should be `makeBinaryWrapper`, not a blocker this time.
