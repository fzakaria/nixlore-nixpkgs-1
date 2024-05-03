From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs 0.85: process_memory_range.cc(75) read out of range
Date: Fri, 03 May 2024 11:41:53 +0000
Message-ID: <308565.c2092834320@nixpkgs.nixlore.dev>
In-Reply-To: <308565@nixpkgs.nixlore.dev>
References: <308565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308565#issuecomment-2092834320
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is seems related to https://github.com/NixOS/nixpkgs/issues/305779. On wayland it doesn't coredump. betaflight-configurator has problems with nwjs >=0.85.0 which I thought was specific with it, but looks like there's a general problem with nwjs 0.85.0 in nixos.
