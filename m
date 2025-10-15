From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 15 Oct 2025 16:25:17 +0000
Message-ID: <415566.c3407311069@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-3407311069
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed revised wording with recommendations for users. I think dropping in 26.11 is the most likely outcome at this point. The [Determinate Systems fork of Nix](https://github.com/DeterminateSystems/nix-src/issues/224) is dropping support around the release of 25.11 and that issue has some usage statistics, but I think that timing would be premature for Nixpkgs – we are already in the freeze period, and we have more users with personal hardware as opposed to corporate devices and CI builders on fixed update schedules. 26.05 isn’t impossible, but 26.11 seems natural to me, given the release of the first macOS version that doesn’t support the platform and the potential implications for the SDK, libc++, and source releases.
