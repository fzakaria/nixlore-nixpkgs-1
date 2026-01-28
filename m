From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 16:04:24 +0000
Message-ID: <420528.c3812188917@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3812188917
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do I need to do anything more than swap out the `nix-channel` to point to the tarball for that specific commit, and then rebuild the system?

I wouldn't suggest rebuilding your whole system, because this is based on the bleeding edge branch (master).  That would work though, in theory.

What I would personally do is something like `nix build github:corngood/nixpkgs/godot-darwin#godot_4_6`.
