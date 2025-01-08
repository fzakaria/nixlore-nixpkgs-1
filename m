From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: fix test errors
Date: Wed, 08 Jan 2025 21:41:21 +0000
Message-ID: <371815.c2578721396@nixpkgs.nixlore.dev>
In-Reply-To: <371815@nixpkgs.nixlore.dev>
References: <371815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371815#issuecomment-2578721396
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been able to deploy with this patch and the one from https://github.com/NixOS/nixpkgs/pull/369859, but it seems like a dangerous solution to me. The test seems to be related to database recovery. If the actual database recovery functionality is broken as well, I don't know whether it would be a good idea to ship this.
