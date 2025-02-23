From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2-unstable-2025-01-24
Date: Sun, 23 Feb 2025 03:20:19 +0000
Message-ID: <383686.c2676535871@nixpkgs.nixlore.dev>
In-Reply-To: <383686@nixpkgs.nixlore.dev>
References: <383686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383686#issuecomment-2676535871
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpalharini I've not been able to run this branch locally (aarch64-darwin). When I tried from a nix shell I got a segfault. Running `nix run github:jpalharini/nixpkgs/bump-espanso#espanso` hangs.

This may be a problem on my end -- new device. How are you running / how have you tested this?
