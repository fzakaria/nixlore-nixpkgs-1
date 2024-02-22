From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Thu, 22 Feb 2024 15:01:39 +0000
Message-ID: <288829.rc1499389182@nixpkgs.nixlore.dev>
In-Reply-To: <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1499389182
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix

Oh. Is it absolutely necessary to move jax to the let-in and change the formatting?
