From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Mon, 01 Jul 2024 07:41:07 +0000
Message-ID: <303320.r2150652401@nixpkgs.nixlore.dev>
In-Reply-To: <303320@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#pullrequestreview-2150652401
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi!

Thanks for submitting this PR!

A few remarks:

1. Pass only the new nix files through `nixfmt-rfc-style`
2. Add a release notes
3. Add a `glances.md` files
4. Add tests
5. Add release note

Get some inspiration from `glance` (without `s`) at https://github.com/NixOS/nixpkgs/pull/323743

Let me know if you need some help.
