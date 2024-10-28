From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 02:25:24 +0000
Message-ID: <347222.c2440405707@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440405707
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i tried this `arunoruto.url = "github:arunoruto/flake";` `arunoruto.packages.${system}.zen-browser` but having some issue getting it to run

You can just run `nix build github:arunoruto/flake#zen-browser` and then `./result/bin/zen`, no need to import the whole flake to your config for testing.
