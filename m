From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 20 Jan 2024 19:03:32 +0000
Message-ID: <274052.rc1460613787@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441225738@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441225738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1460613787
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +      example = literalExpression ''
> +        [
> +          "https://matrix.to/#/#yourroom:example.org"
> +          "https://matrix.to/#/#anotherroom:example.org"
> +        ]
> +      '';
> +      description = lib.mdDoc ''
> +        A list of rooms to protect (matrix.to URLs).

Resolved, Github didn't mark as outdated, as a new line was added.
