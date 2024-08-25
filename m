From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: only include foundationdb for linux builds
Date: Sun, 25 Aug 2024 18:34:40 +0000
Message-ID: <337162.c2308952391@nixpkgs.nixlore.dev>
In-Reply-To: <337162@nixpkgs.nixlore.dev>
References: <337162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337162#issuecomment-2308952391
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao yes it is, but the package in nixpkgs doesn't support darwin https://github.com/NixOS/nixpkgs/blob/0799b6de749b863c5a647a35d2a9a018860ba299/pkgs/servers/foundationdb/cmake.nix#L128-L129
There are builds elsewhere I can find that work on Darwin, but I'm not familiar enough with Foundationdb to resolve the issues when attempting to build it on Darwin.

@onny there is no upstream issue as they offer a version of stalwart with and without foundationdb, and they are using the prebuilt version from foundationdb to link against. The comment I added states that foundationdb isn't available on darwin, should I be more specific that nixpkgs' version of foundationdb doesn't build against darwin?
