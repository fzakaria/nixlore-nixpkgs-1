From: "natsukium-bot" <natsukium-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apted: init at 1.0.3
Date: Sun, 29 Dec 2024 14:33:29 +0000
Message-ID: <277506.rc1899142637@nixpkgs.nixlore.dev>
In-Reply-To: <277506.patch.ae71e676abea@nixpkgs.nixlore.dev>
References: <277506@nixpkgs.nixlore.dev> <277506.patch.ae71e676abea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277506#discussion_r1899142637
X-GitHub-Login: natsukium-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apted/default.nix b/pkgs/development/python-modules/apted/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "apted";
> +    rev = "828b3e3f4c053f7d35f0b55b0d5597e8041719ac";
> +    hash = "sha256-h8vJDC5TPpyhDxm1sHiXPegPB2eorEgyrNqzQOzSge8=";
> +  };
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  meta = with lib; {

**[nixpkgs-lint]** reported by [reviewdog](https://github.com/reviewdog/reviewdog) :dog:
binding with expression: remove with expression
