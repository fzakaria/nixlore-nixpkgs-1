From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Thu, 23 May 2024 02:23:45 +0000
Message-ID: <311799.rc1610881142@nixpkgs.nixlore.dev>
In-Reply-To: <311799.rc1601757270@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.rc1601757270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1610881142
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "ratchet";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sethvargo";
> +    repo = "ratchet";
> +    rev = "d57cc1a53c022d3f87c4820bc6b64384a06c8a07";

Here's another case where leaveDotGit is used for a similar purpose

https://github.com/NixOS/nixpkgs/pull/273438/files

It might be worth migrating to this approach in a future update.
