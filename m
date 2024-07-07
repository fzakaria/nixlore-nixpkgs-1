From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mygui: 3.4.2 -> 3.4.3
Date: Sun, 07 Jul 2024 20:27:55 +0000
Message-ID: <314030.c2212562267@nixpkgs.nixlore.dev>
In-Reply-To: <314030@nixpkgs.nixlore.dev>
References: <314030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314030#issuecomment-2212562267
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg Weird, I got it to compile with this package definition: https://codeberg.org/PopeRigby/nixos/src/commit/dc6c2a9cc7efa28f6af096a3e70956d03de4c174/packages/openmw-nightly/package.nix#L45

It doesn't actually launch though, because it complains about the OpenSceneGraph DAE plugin being missing.
