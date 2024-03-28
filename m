From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Thu, 28 Mar 2024 22:30:17 +0000
Message-ID: <288898.c2026242752@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-2026242752
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>instead of making the Projucer optional, it is instead better to add multiple-output derivation support.

Do you mean adding an entry to `all-packages.nix` so there's a new package? (Like what bespoke synth does to have `bespokesynth` and `bespokesynth-with-vst2` [here](https://github.com/NixOS/nixpkgs/blob/4cabba34a34ad591d28bb110dfb5499d92781437/pkgs/top-level/all-packages.nix#L30135-L30141).)

If so, I think that's a good idea. Projucer especially makes sense to have available as a separate package.

PS: while you're at it, it might be a good opportunity to rebase to master and fix the merge conflict.
