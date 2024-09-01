From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Sun, 01 Sep 2024 17:24:53 +0000
Message-ID: <328712.c2323433136@nixpkgs.nixlore.dev>
In-Reply-To: <328712@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#issuecomment-2323433136
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @oxalica!
I now understand what Sandro was talking about with `meta.badPlatforms` (CUDA does something similar), so I switched to that instead. I'll spin off a PR fixing this.
