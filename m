From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: init at 0.2.23
Date: Wed, 04 Dec 2024 05:05:29 +0000
Message-ID: <355105.rc1868724311@nixpkgs.nixlore.dev>
In-Reply-To: <355105.patch.b363ffa9a8df@nixpkgs.nixlore.dev>
References: <355105@nixpkgs.nixlore.dev> <355105.patch.b363ffa9a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355105#discussion_r1868724311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "emarsden";
> +    repo = "dash-mpd-cli";
> +    rev = "v${version}";
> +    hash = "sha256-gRtt7iocGmnFpdTEMv/U4izeR/NtdYYXX3eFXW5LGYs=";
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

Please ask upstream to provide a lock file.
