From: "Tofixrs" <Tofixrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mygui: 3.4.2 -> 3.4.3
Date: Thu, 18 Jul 2024 21:02:41 +0000
Message-ID: <314030.c2237581450@nixpkgs.nixlore.dev>
In-Reply-To: <314030@nixpkgs.nixlore.dev>
References: <314030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314030#issuecomment-2237581450
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JohnAZoidberg I actually am using the new version. `mygui'` uses `inputs.mygui.legacyPackages.x86_64-linux.mygui` which is defined in my flake: https://codeberg.org/PopeRigby/nixos/src/commit/dc6c2a9cc7efa28f6af096a3e70956d03de4c174/flake.nix#L40

you are using openmw nightly here so thats why it works for you
so i guess to get this pr merged we need to wait for openmw  to update to 0.49 which uses new mygui version
