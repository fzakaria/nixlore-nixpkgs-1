From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.stdenv: lift out of scope
Date: Sat, 04 Jan 2025 02:50:29 +0000
Message-ID: <370781.c2570019489@nixpkgs.nixlore.dev>
In-Reply-To: <370781@nixpkgs.nixlore.dev>
References: <370781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370781#issuecomment-2570019489
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging as it can’t make it worse and seems to fix the basic tests I was doing, but base branch evals are meant to be cached so I really don’t know where the warnings are coming from and I’m worried it will block the channel.

Actually is it just because we recurse into `qt6Packages`? It’s probably that. Maybe we should condition on aliases or something.
