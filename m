From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 18:51:54 +0000
Message-ID: <334924.rc1718854987@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1718824747@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1718824747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718854987
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -33,4 +33,5 @@ recurseIntoAttrs {
>      inherit (references) samples;
>    };
>    writeTextFile = callPackage ./write-text-file.nix {};
> +  addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};

Yeah, that's super fair. I don't think I'm comfortable with having this specific test in CI (as I currently understand it) so this might need to go into the "documented but not tested" bucket.

I'm also open to learning about CI and why this is safe.
