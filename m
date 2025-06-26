From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: Fix wayland support
Date: Thu, 26 Jun 2025 08:50:32 +0000
Message-ID: <419973.c3007710568@nixpkgs.nixlore.dev>
In-Reply-To: <419973@nixpkgs.nixlore.dev>
References: <419973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3007710568
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is a problem with the tooling (nixpkgs-review) not dealing with the if statement correctly

It's impossible. It uses the same Nix on your machine.

When it happens you should check what's on master, because it merges it into master in a worktree before eval.
