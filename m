From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: ensure consistent hashes by setting file permissions after fetching
Date: Sun, 20 Oct 2024 20:37:19 +0000
Message-ID: <350063.c2425210669@nixpkgs.nixlore.dev>
In-Reply-To: <350063@nixpkgs.nixlore.dev>
References: <350063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350063#issuecomment-2425210669
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related bug in pnpm recently got fixed in https://github.com/pnpm/pnpm/pull/8625, and got released in pnpm 9.12.2 4 days ago.
This pnpm version bump recently got merged into nixpkgs, which made pnpmDeps hashes change, see https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2423167951.

Were you using the same pnpm version on the 22.04 and 24.04 ubuntu machines? Would you mind testing it with pnpm 9.12.2?

(The merge conflict was caused by a formatting change, nothing to worry about when rebasing)
