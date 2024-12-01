From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sun, 01 Dec 2024 04:15:06 +0000
Message-ID: <357229.rc1864727694@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1864102195@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1864102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864727694
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/kanboard.nix b/nixos/tests/web-apps/kanboard.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  {
> +    name = "kanboard";
> +    meta.maintainers = with pkgs.lib.maintainers; [ yzx9 ];
> +
> +    nodes = {
> +      machine =
> +        { ... }:

Got it!
