From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 31 Dec 2023 20:26:56 +0000
Message-ID: <269551.c1873032818@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1873032818
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't include a way to turn off the `ldso.nix` module entirely, as my assumption was that any custom setups could provide their own files to the `environment.ldso` and `environment.ldso32` options to declaratively set up their own loaders, as this PR changed the `nix-ld` module to do. Is that not enough for your usecase for some reason?
