From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 01:48:13 +0000
Message-ID: <348149.rc1802220863@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1802220863
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,305 @@
> [...]
> +  yapf,
> +  zap-chip,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "home-assistant-chip-wheels";
> +  version = "2024.9.0";
> +  src = fetchFromGitHub {

While this approach shows great ingenuity, I think compressing and then decompressing this is fairly undesirable. Earlier this year, I was able to check out the full source tree with ~800MB. I need to do some digging to figure out how I did it, would you mind waiting to merge this for another day to give me time to investigate?
