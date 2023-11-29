From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 13:35:57 +0000
Message-ID: <269551.c1831910180@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1831910180
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding using `nix-ld` by default, one reason not to is that it doesn't build on as many platforms as one might like for something enabled by default (in particular, it doesn't build on `i686-linux`, but I assume more).

Also, if an environment variable can get around it... people *will* package things for nixos by just setting the environment variable, rather than actually making it run from the store properly. That may not fly in nixpkgs, but it will be in the wild. I, for one, don't want that to happen.

Nix is something of an "eat your vegetables" ecosystem, and I think it needs to stay that way, in order not to come tumbling down.
