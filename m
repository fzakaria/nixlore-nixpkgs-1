From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 13:59:27 +0000
Message-ID: <332983.r2225271302@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#pullrequestreview-2225271302
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not working for me on aarch64-darwin:
```
openmpi> *** Configuring PMIx
openmpi> configure: WARNING: yes/no are invalid responses for --with-pmix-libdir.  Please specify a path.
openmpi> configure: error: Cannot continue
