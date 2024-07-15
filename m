From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13, fix tests, move to by-name
Date: Mon, 15 Jul 2024 18:02:55 +0000
Message-ID: <327430.rc1678208381@nixpkgs.nixlore.dev>
In-Reply-To: <327430.patch.ef1a647f32a3@nixpkgs.nixlore.dev>
References: <327430@nixpkgs.nixlore.dev> <327430.patch.ef1a647f32a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327430#discussion_r1678208381
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      url = "https://patch-diff.githubusercontent.com/raw/enkore/i3pystatus/pull/869.patch";
> +      hash = "sha256-irrD+yQui9GV+tnsDD3Gr9zJNJxWtvMIw+Hm0cUt7og=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    python3Packages.pytestCheckHook

Move to `nativeCheckInputs`.
