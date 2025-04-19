From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: fix build, add libebur128 for ReplayGain
Date: Sat, 19 Apr 2025 13:50:04 +0000
Message-ID: <399896.c2816716445@nixpkgs.nixlore.dev>
In-Reply-To: <399896@nixpkgs.nixlore.dev>
References: <399896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399896#issuecomment-2816716445
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest just `fetchpatch`ing the [commit](https://github.com/fooyin/fooyin/commit/e44e08abb33f01fe85cc896170c55dbf732ffcc9) from upstream that fixes it.
