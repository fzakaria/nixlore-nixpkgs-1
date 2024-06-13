From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 09:57:01 +0000
Message-ID: <317258.c2165180454@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2165180454
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it failing build for you too?

Seems this is because I disabled `fetchSubmodules`, and the patch is applied to a submodule. But just enabling `fetchSubmodules` clones a lot of unnecessary stuff that isn't used. Is it possible to fetch only that submodule?
