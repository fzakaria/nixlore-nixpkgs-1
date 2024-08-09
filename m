From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: add missing su dependency
Date: Fri, 09 Aug 2024 08:58:42 +0000
Message-ID: <333394.c2277486148@nixpkgs.nixlore.dev>
In-Reply-To: <333394@nixpkgs.nixlore.dev>
References: <333394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333394#issuecomment-2277486148
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some consideration with @katexochen, it became clear that this won't work in sandboxed cases anyway, as `newuidmap` and `newgidmap` won't be suid. 

Will add a hint in another PR instead.
