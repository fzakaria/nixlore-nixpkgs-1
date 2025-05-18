From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Sun, 18 May 2025 22:52:35 +0000
Message-ID: <403938.c2889256224@nixpkgs.nixlore.dev>
In-Reply-To: <403938@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#issuecomment-2889256224
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to not only affect the nixpkg, but other non-flatpak packages: [bottlesdevs/Bottles#3860](https://github.com/bottlesdevs/Bottles/issues/3860) Seemingly introduced in 5.18? Searching further I found this https://aur.archlinux.org/packages/bottles#comment-1018093. I have `programs.gamemode.enabled = true;` so maybe try that for the moment and then we probably need to add it as a dependency? @lblasc @Sirius902

@XBagon Adding `programs.gamemode.enable = true;` seems to have fixed the issue for me, looks like making it a dependency would be best.
