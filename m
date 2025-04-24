From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootspec: generalize the bootspec tooling packaging
Date: Thu, 24 Apr 2025 16:06:14 +0000
Message-ID: <401484.c2828157653@nixpkgs.nixlore.dev>
In-Reply-To: <401484@nixpkgs.nixlore.dev>
References: <401484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401484#issuecomment-2828157653
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [snip] It's not clear to me why a Lix fork of it is better than the DeterminateSystems repo, or a NixOS fork.

It's a matter of who maintain what. Your repo is under your control and your roadmaps, its governance is also defined by what you want to accomplish, e.g. JSON schemas for Bootspec.

A NixOS fork might be under institutional team maintenance (this team doesn't seem to exist anyway for now).

If you read well, there's no Lix fork here. It's just a project in another location in a staging area called lix-community following the nix-community model, and it will have its own governance model and roadmaps.
