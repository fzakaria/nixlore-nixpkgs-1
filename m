From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Thu, 24 Jul 2025 23:01:45 +0000
Message-ID: <418507.c3115251295@nixpkgs.nixlore.dev>
In-Reply-To: <418507@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#issuecomment-3115251295
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I've been using this since it started, but on latest unstable, `rimsort` fails to launch with `Cannot mix incompatible Qt library (6.9.1) with this library (6.9.0)`. I can't revert due to force-pushes, so I was wondering if anything can be done. Thanks for your work on this.

fwiw the commits are still there, e.g. 2 force-pushes up it says:

weirdrock [force-pushed](https://github.com/NixOS/nixpkgs/compare/5369d5afe939da7e9aaa4c0a20931b2f46e720bc..690b47a34beb8e31181381d840b7aa83beac9967) the init-rimsort branch from [5369d5a](https://github.com/NixOS/nixpkgs/commit/5369d5afe939da7e9aaa4c0a20931b2f46e720bc) to [690b47a](https://github.com/NixOS/nixpkgs/commit/690b47a34beb8e31181381d840b7aa83beac9967)

I can run `NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?rev=5369d5afe939da7e9aaa4c0a20931b2f46e720bc#rimsort" --impure`

You can trace those back to whatever commits are working for you
