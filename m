From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 19:33:45 +0000
Message-ID: <319875.rc1640259032@nixpkgs.nixlore.dev>
In-Reply-To: <319875.rc1640216038@nixpkgs.nixlore.dev>
References: <319875@nixpkgs.nixlore.dev> <319875.rc1640216038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875#discussion_r1640259032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -2,6 +2,7 @@
>  let
>    inherit (pkgs) lib;
>    inherit (lib) hasPrefix removePrefix;
> +  fs = lib.fileset;

Yeah that's fair, I think it's just smaller and I'm kind of used to it by now. It's like a qualified import (`use foo::bar as fb` in Rust, or `import qualified Foo.Bar as FB` in Haskell)
