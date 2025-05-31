From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_{12,13,14,15}: fix build with Python 3.13
Date: Sat, 31 May 2025 13:52:55 +0000
Message-ID: <412548.c2925215729@nixpkgs.nixlore.dev>
In-Reply-To: <412548@nixpkgs.nixlore.dev>
References: <412548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412548#issuecomment-2925215729
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently builds on GitHub Actions (for llvm_{12,13,14,15}) on x86_64-linux, aarch64-linux, and aarch64-darwin, but NOT x86_64-darwin, due to some (seemingly flakey?) libuv test failures. Trying to rebuild now.
