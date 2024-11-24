From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Sun, 24 Nov 2024 22:55:37 +0000
Message-ID: <354184.rc1855566964@nixpkgs.nixlore.dev>
In-Reply-To: <354184.patch.27f710f85937@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev> <354184.patch.27f710f85937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#discussion_r1855566964
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "Recaf";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-aVOVfrACawYc9VlBZ6+IHiCDGPOsVLdAvwQHdByZ584=";
> +  };
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  mvnHash = "sha256-MPPZXQilmMaj8n5SXP7fG1Q95pH5Ydu7jU+KRS9beO8=";

For some reason, this hash is different on ARM.
`sha256-r7yWnPAuk4zp11eP8D3QG2zP5qa/2lPsfWxOLuGbC8U=` vs. the value above.
