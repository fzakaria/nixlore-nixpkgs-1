From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-hdr-layer-kwin6: init at 0-unstable-2024-10-19
Date: Sun, 03 Nov 2024 09:36:54 +0000
Message-ID: <345805.rc1826940704@nixpkgs.nixlore.dev>
In-Reply-To: <345805.patch.899a7b2472bc@nixpkgs.nixlore.dev>
References: <345805@nixpkgs.nixlore.dev> <345805.patch.899a7b2472bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345805#discussion_r1826940704
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4696,6 +4696,12 @@
> [...]
>      githubId = 34611103;
>    };
> +  d4rk = {
> +    name = "Anoop Menon";
> +    email = "d4rk@blackvoltage.org";
> +    github = "d4rk";
> +    githubId = 22163;
> +  };

This should ideally be in a separate commit. And the other commit should say "init at 0-unstable-2024-10-19"
