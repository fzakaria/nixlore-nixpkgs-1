From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 02 Jun 2024 20:12:46 +0000
Message-ID: <274052.rc1623645562@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1623645002@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1623645002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1623645562
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,279 @@
> [...]
> +                "https://matrix.to/#/#anotherroom:example.org"
> +              ]
> +            '';
> +            description = ''
> +              A list of rooms to protect (matrix.to URLs).
> +              These can also be configured interactively.
> +
> +              Note that this option does nothing in Draupnir v2+!

I wonder if we should keep it for users who choose to override the package with 1.x? Or should we remove the option completely?
