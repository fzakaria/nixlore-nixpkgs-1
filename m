From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Sun, 11 Feb 2024 17:21:28 +0000
Message-ID: <286948.rc1485632361@nixpkgs.nixlore.dev>
In-Reply-To: <286948.patch.5a0488839d1d@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.patch.5a0488839d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1485632361
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix

> dependencies of numpyro, https://logs.ofborg.org/?key=nixos/nixpkgs.286948&attempt_id=fdcc94b9-0437-47b0-ab64-0c808fcdc01b

I don't understand this interface at all, but I suspect it's pytorch from master failing: https://hydra.nixos.org/build/248981792
