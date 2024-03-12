From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndstrim: init at 0.2.1
Date: Tue, 12 Mar 2024 16:40:57 +0000
Message-ID: <295353.rc1521800571@nixpkgs.nixlore.dev>
In-Reply-To: <295353.patch.e908c6a0e666@nixpkgs.nixlore.dev>
References: <295353@nixpkgs.nixlore.dev> <295353.patch.e908c6a0e666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295353#discussion_r1521800571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndstrim/package.nix b/pkgs/by-name/nd/ndstrim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      url = "https://github.com/Nemris/ndstrim/commit/8147bb31a8fb5765f33562957a61cb6ddbe65513.patch";
> +      hash = "sha256-HsCc5un9dg0gRkRjwxtjms0cugqWhcTthGfcF50EgYA=";
> +    })
> +  ];
> +
> +  # TODO: remove once the patch above is merged
> +  postPatch = ''
> +    cp /build/source/Cargo.lock /build/ndstrim-${version}-vendor.tar.gz/Cargo.lock

I never seen such usage of a hardcoded reference to the build directory...
