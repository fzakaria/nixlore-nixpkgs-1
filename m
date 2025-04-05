From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: 2.18.2 -> 2.27.2
Date: Sat, 05 Apr 2025 08:25:17 +0000
Message-ID: <394875.c2780579705@nixpkgs.nixlore.dev>
In-Reply-To: <394875@nixpkgs.nixlore.dev>
References: <394875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394875#issuecomment-2780579705
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to an unknown error, I'm unable to get the correct build results for aarch64-darwin using GitHub Actions nixpkgs-review. Could anyone help me out?

You might run out of memory or disk space with Github Actions. You can try to limit memory usage by limiting amount of parallel jobs - see: https://nix.dev/manual/nix/2.24/advanced-topics/cores-vs-jobs .
