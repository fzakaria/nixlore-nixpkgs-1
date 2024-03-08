From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Fri, 08 Mar 2024 17:04:03 +0000
Message-ID: <289135.c1986074560@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1986074560
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` probably  would have caught this, unfortunately it's too much for my laptop, as is trying to test things on staging, as that requires rebuilding all of stdenv, and that deadlocks everything due to running out of memory
