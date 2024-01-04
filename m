From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-critic: init at 0.11.0
Date: Thu, 04 Jan 2024 10:42:16 +0000
Message-ID: <278450.rc1441595510@nixpkgs.nixlore.dev>
In-Reply-To: <278450.patch.6e533207335e@nixpkgs.nixlore.dev>
References: <278450@nixpkgs.nixlore.dev> <278450.patch.6e533207335e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278450#discussion_r1441595510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-critic/package.nix b/pkgs/by-name/go/go-critic/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = go-critic;
> +      command = "gocritic version";
> +    };
> +    updateScript = nix-update-script { };

This shouldn't be needed.
