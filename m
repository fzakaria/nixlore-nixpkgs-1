From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.autosub: init at 2021-06-29
Date: Sat, 16 Nov 2024 15:40:36 +0000
Message-ID: <356158.c2480621156@nixpkgs.nixlore.dev>
In-Reply-To: <356158@nixpkgs.nixlore.dev>
References: <356158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356158#issuecomment-2480621156
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing test is due to my entry from `lib.maintainers` missing, which
I expected to be present before this one with [this PR] already merging.

[this PR]: https://github.com/NixOS/nixpkgs/pull/354823
