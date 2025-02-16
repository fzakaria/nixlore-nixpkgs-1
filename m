From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syne-tune: init at 0.13.0
Date: Sun, 16 Feb 2025 21:48:45 +0000
Message-ID: <367353.rc1957422135@nixpkgs.nixlore.dev>
In-Reply-To: <367353.patch.dfdf50e30a5a@nixpkgs.nixlore.dev>
References: <367353@nixpkgs.nixlore.dev> <367353.patch.dfdf50e30a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367353#discussion_r1957422135
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syne-tune/default.nix b/pkgs/development/python-modules/syne-tune/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "syne_tune"
> +  ];
> +
> +  meta = {
> +    description = "Large scale and asynchronous Hyperparameter and Architecture Optimization at your fingertips";
> +    homepage = "https://github.com/syne-tune/syne-tune";
> +    changelog = "https://github.com/syne-tune/syne-tune/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

all new packages need maintainers. Add yourself or find a willing adopter
