From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Thu, 22 Feb 2024 15:13:54 +0000
Message-ID: <288829.rc1499407863@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1499389182@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1499389182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1499407863
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix

Iiuc this is necessary to use it in passthru. If there's another way I'm happy to change
