From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Thu, 23 Nov 2023 18:20:05 +0000
Message-ID: <268871.rc1403653335@nixpkgs.nixlore.dev>
In-Reply-To: <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1403653335
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -606,3 +601,98 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +    file = "/nix/store/vm9zf9wvfd628cchj0hdij1g4hzjrcz9-source/nixos/modules/config/system-path.nix";
> +    line = 62;
> +  } ]
> +  ```
> +  Not to be confused with `definitionsWithLocations`, which is the same but for option _definitions_.
> +- Improved error message for option declarations missing `mkOption`
> +
> +### Breaking changes and deprecations {#sec-release-23.11-lib-breaking-changes-deprecations}

Breaking changes should go first, not last.
