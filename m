From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 27 Dec 2024 19:09:23 +0000
Message-ID: <360151.c2563961619@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2563961619
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run the emulator in headless mode both on x86_64-linux and aarch64-darwin (when built as can be seen [here](https://github.com/rhinofi/android-nixpkgs-test/blob/ef031810d7d2bb837dd58e09f36dbb645ed38bab/flake.nix#L30-L46)), but I'm having some issues with dev shell  created via [devenv's android module](https://github.com/cachix/devenv/blob/991abff153b995192bf36655394246fc97ba8627/src/modules/integrations/android.nix) which seems to include the x86 emulator on aarch64-darwin. Don't have the time to debug it further now, but can get back to it early next week
