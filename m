From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Removing GHC 8.10
Date: Tue, 11 Feb 2025 21:17:34 +0000
Message-ID: <346214.c2652088517@nixpkgs.nixlore.dev>
In-Reply-To: <346214@nixpkgs.nixlore.dev>
References: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214#issuecomment-2652088517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past two years, people have occasionally opened issues about ghcjs regressions (these happen inevitably because we can't test the full ghcjs on Hydra due to its close 4GB output size).

- https://github.com/NixOS/nixpkgs/issues/260271
- https://github.com/NixOS/nixpkgs/issues/376582

However, I haven't really been able to turn up any active projects that would suffer significantly. The Reflex/whatever it's called ecosystem heavily pins nixpkgs (maybe beyond what is reasonable), but it is also prevalent in other users, probably since ghcjs has to be manually compiled (e.g. dhall-lang.org, [miso](https://github.com/dmjio/miso), …). On balance, it seems justifiable to drop it, especially since the JS backend for GHC keeps improving (as does our support for it) and we don't really have active maintainers for it on the nixpkgs side.

I'm not sure if we should maybe do a last call on Discourse?
