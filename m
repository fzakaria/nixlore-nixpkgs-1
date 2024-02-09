From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Fri, 09 Feb 2024 19:45:31 +0000
Message-ID: <273998.c1936507569@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1936507569
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on a flake-based system, so I ran nix build nixpkgs#grafana.goModules

FWIW it doesn't matter whether or not you're using flakes (I'm too in fact), you can still use `nix-build` on local git checkouts.

Anyways, as I said, I'm pretty sure that this is a Nix bug. I'll open a bug over there.
