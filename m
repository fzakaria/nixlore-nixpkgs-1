From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 13 Sep 2024 18:35:34 +0000
Message-ID: <338181.c2349833045@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2349833045
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix still uses `$TMPDIR` unconditionally for things like unpacking some source trees, so `build-dir` isn’t a complete solution.
