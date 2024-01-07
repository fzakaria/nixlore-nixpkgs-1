From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.2.5.1pre -> 1.2.8
Date: Sun, 07 Jan 2024 12:45:26 +0000
Message-ID: <279253.c1880049937@nixpkgs.nixlore.dev>
In-Reply-To: <279253@nixpkgs.nixlore.dev>
References: <279253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279253#issuecomment-1880049937
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the nixos test is already broken, so this is going to be hard to test without some maintainer help.

`packagekitd[751]: Failed to load the backend: opening module nix failed : /nix/store/zb5bwznknl8fh9q2yv5qrhpjmx1d0ad1-packagekit-1.2.8/lib/packagekit-backend/libpk_backend_nix.so: cannot open shared object file: No such file or directory`
