From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 08 Jul 2024 19:06:16 +0000
Message-ID: <324127.rc1669143310@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669020400@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669020400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1669143310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -610,6 +610,7 @@ mapAliases ({
>    imagemagick7 = imagemagick; # Added 2021-02-22
>    imagemagick7_light = imagemagick_light; # Added 2021-02-22
>    imlib = throw "imlib has been dropped due to the lack of maintenance from upstream since 2004"; # Added 2023-01-04
> +  immich-cli = throw "the legacy immich cli has been dropped in favour of the new 'immich.cli'"; # Added 2024-07-06

I see. The old immich-cli should at least be removed in a separate commit.
