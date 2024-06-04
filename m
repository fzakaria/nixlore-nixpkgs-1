From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Tue, 04 Jun 2024 12:48:46 +0000
Message-ID: <317138.rc1625945774@nixpkgs.nixlore.dev>
In-Reply-To: <317138.patch.408406c2ff06@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev> <317138.patch.408406c2ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#discussion_r1625945774
X-GitHub-Login: OPNA2608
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

I'm not sure if this is at the correct level, shouldn't this be present in all of the individual tests?
