From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Fri, 14 Mar 2025 15:32:46 +0000
Message-ID: <379091.rc1995788507@nixpkgs.nixlore.dev>
In-Reply-To: <379091.rc1994082687@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.rc1994082687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1995788507
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -17,15 +17,18 @@
> [...]
>    cmakeBuild = import ./cmake.nix args;
>  in
>  {
>    foundationdb73 = cmakeBuild {
> -    version = "7.3.42";
> -    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
> +    version = "7.3.62";
> +    hash = "sha256-tPB/jJbdC11wQvPOI5KtlpQgw9yVLBhxABGgDSBpwBU=";

The odd-numbered releases have AVX enabled, we want the odd-numbered releases.
