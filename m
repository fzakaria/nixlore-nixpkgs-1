From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.21.1 -> 0.21.3
Date: Sun, 11 Aug 2024 11:25:34 +0000
Message-ID: <333488.c2282725436@nixpkgs.nixlore.dev>
In-Reply-To: <333488@nixpkgs.nixlore.dev>
References: <333488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333488#issuecomment-2282725436
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some relevant discussion can be found in https://github.com/NixOS/nixpkgs/pull/333660

to make this go smoother, we're introducing new attribute for newer version of libgit2. That way rust updates won't be coupled with unrelated update causing a lot of rebuilds that has to go through staging. libgit2 version was the only blocker for this update as you can see in the linked PR.
