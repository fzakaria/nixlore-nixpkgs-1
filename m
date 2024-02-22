From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oscscreen: init at unstable-2023-03-23
Date: Thu, 22 Feb 2024 20:04:26 +0000
Message-ID: <290148.rc1499875719@nixpkgs.nixlore.dev>
In-Reply-To: <290148.patch.3cbe64e9d15e@nixpkgs.nixlore.dev>
References: <290148@nixpkgs.nixlore.dev> <290148.patch.3cbe64e9d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290148#discussion_r1499875719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscscreen/default.nix b/pkgs/development/python-modules/oscscreen/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "npyscreen";
> +    rev = "e2a97e4a201e2d7d5de3ee033071a7f93592b422";
> +    hash = "sha256-0Im1kVFa11AW+7Oe95XvkfxSlaux6bkKaHSQy6hJCN8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

I am a bit confused why wheel is required here
