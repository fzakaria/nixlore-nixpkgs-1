From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20240422 -> 20240728
Date: Sun, 04 Aug 2024 13:47:52 +0000
Message-ID: <332084.rc1703209935@nixpkgs.nixlore.dev>
In-Reply-To: <332084.patch.25f283f361f8@nixpkgs.nixlore.dev>
References: <332084@nixpkgs.nixlore.dev> <332084.patch.25f283f361f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332084#discussion_r1703209935
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -47,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>        Second Edition, by Al Aho, Brian Kernighan, and Peter Weinberger
>        (Addison-Wesley, 2023, ISBN 0-13-826972-6).
>      '';
> -    changelog = "https://github.com/onetrueawk/awk/blob/${finalAttrs.src.rev}/ChangeLog";
> +    changelog =

... and it looks like a bug from formatter
