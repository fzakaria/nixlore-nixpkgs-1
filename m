From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: specify that mebibytes are used when it's ambiguous
Date: Fri, 11 Jul 2025 12:22:17 +0000
Message-ID: <424169.c3062117827@nixpkgs.nixlore.dev>
In-Reply-To: <424169@nixpkgs.nixlore.dev>
References: <424169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424169#issuecomment-3062117827
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the same reasons one wouldn't write `1 hour (60 * 60s)`. That kind of super-documentation scales badly IMHO. If I had to choose I would prefer `mebibyte` but then one could also fear users wont learn about "MiB" so I would just write "MiB". I guess it's part of those things one has to learn, And if it's misunderstood as MB then so be it, it's not a huge mistake anyway (is it  xD ?)
