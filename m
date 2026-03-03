From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: allow darwin
Date: Tue, 03 Mar 2026 22:06:24 +0000
Message-ID: <356117.c3993857002@nixpkgs.nixlore.dev>
In-Reply-To: <356117@nixpkgs.nixlore.dev>
References: <356117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356117#issuecomment-3993857002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this got forgotten. I fixed the merge conflicts, minimized the diff a little bit, and tested this builds on aarch64-darwin when rebased upon latest `master`. I tested that it doesn't crash on the Nix community's `aarch64-darwin` builder, but I'm not sure it will be functional on a real aarch64-darwin machine. I am merging anyway.
