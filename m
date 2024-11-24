From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] em100: init at 0-unstable-2024-11-14
Date: Sun, 24 Nov 2024 12:01:53 +0000
Message-ID: <355998.rc1855432696@nixpkgs.nixlore.dev>
In-Reply-To: <355998.patch.313065f7f41e@nixpkgs.nixlore.dev>
References: <355998@nixpkgs.nixlore.dev> <355998.patch.313065f7f41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355998#discussion_r1855432696
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "em100";
> +  version = "unstable-2024-11-14";
> +
> +  src = fetchgit {
> +    url = "https://review.coreboot.org/em100";
> +    rev = "a78b4ba4774f05ecd7af495604b437113596d70e";

Where does this rev come from? Please document e.g. the branch this is taken from.
