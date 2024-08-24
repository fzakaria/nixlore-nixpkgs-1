From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sat, 24 Aug 2024 20:15:45 +0000
Message-ID: <331384.c2308525661@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2308525661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you pass `path` to `cond` as well? It's helpful for things like `recurseForDerivations = true;` which need to be skipped based on their attribute name, but perhaps not their value.
Easy to add now, and avoids yet another function later.
