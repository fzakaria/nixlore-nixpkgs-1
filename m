From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 18:42:03 +0000
Message-ID: <319875.rc1640216038@nixpkgs.nixlore.dev>
In-Reply-To: <319875.patch.2ea14202cc51@nixpkgs.nixlore.dev>
References: <319875@nixpkgs.nixlore.dev> <319875.patch.2ea14202cc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875#discussion_r1640216038
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -2,6 +2,7 @@
>  let
>    inherit (pkgs) lib;
>    inherit (lib) hasPrefix removePrefix;
> +  fs = lib.fileset;

@infinisil, I've seen this `fs = lib.fileset` idiom a couple times in your patches now -- interested in why you're doing it. `fs.unions`, `fs.fileFilter` don't look like better names to me than `fileset.unions` or `fileset.fileFilter`. I'm not strongly opposed or have something else to suggest, just that the choice doesn't yet make me go "heck yes."
