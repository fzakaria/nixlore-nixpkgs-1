From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 09:34:43 +0000
Message-ID: <422889.c3041249097@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3041249097
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance this sounds related to https://github.com/NixOS/nixpkgs/pull/350063

I maybe be able to look more deeply into this later, can you share a reproducer?

I'm thinking about introducing a new version of `pnpm.fetchDeps` where permissions are fixed, because breaking all the existing hashes would be annoying for everyone
