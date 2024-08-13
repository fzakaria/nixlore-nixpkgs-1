From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definedOptionsOnly` option to `evalModules`
Date: Tue, 13 Aug 2024 22:26:23 +0000
Message-ID: <333799.c2287249474@nixpkgs.nixlore.dev>
In-Reply-To: <333799@nixpkgs.nixlore.dev>
References: <333799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333799#issuecomment-2287249474
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still things to address\* but I'm happy to undraft this now.

\* e.g. additional test cases and moving the filtering function to `lib.attrsets`, but I'd like feedback before doing either of these.
