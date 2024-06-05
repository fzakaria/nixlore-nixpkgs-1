From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Wed, 05 Jun 2024 20:17:49 +0000
Message-ID: <317138.rc1628384198@nixpkgs.nixlore.dev>
In-Reply-To: <317138.rc1625945774@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev> <317138.rc1625945774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#discussion_r1628384198
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ydotool.nix b/nixos/tests/ydotool.nix
> @@ -1,115 +1,171 @@
> [...]
> +  };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [
> +      OPNA2608
> +      quantenzitrone
> +    ];
> +  };

Fixed, thanks!
