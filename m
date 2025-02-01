From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.qtmir: Increase Mir startup timeout to fix VM tests on weaker hardware
Date: Sat, 01 Feb 2025 16:43:10 +0000
Message-ID: <377247.c2629022018@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247#issuecomment-2629022018
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have all but `nixosTests.lomiri.desktop-ayatana-indicators` passing on my aarch64 hardware, I assume OfBorg results will cap out at that as well. It just takes an eternity to find any indicator string, and I don't have infinite patience for debugging this rn.

Will prolly end up turning that into a template function that converts an attrset of indicator details into per-indicator tests? Not great, but not testing the only way of properly quitting the session is not an option for me either...
