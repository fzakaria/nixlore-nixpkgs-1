From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 18:12:58 +0000
Message-ID: <330468.c2254600394@nixpkgs.nixlore.dev>
In-Reply-To: <330468@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#issuecomment-2254600394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to bring the closure size reduction for steam-small back but I kinda ran into a general issue which also exists on current nixos-unstable https://github.com/ValveSoftware/steam-runtime/issues/684 and before that is not being fixed, I think this PR will stay on DRAFT to not make more damage.

Edit: Things kinda work even with this bug and that things wheren't starting was yet another bug which I could fix by verifiying the runtime files.
