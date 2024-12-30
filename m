From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 19:04:44 +0000
Message-ID: <369421.c2565823431@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565823431
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The scope-related machinery is optional, and not used by default; there might be a misunderstanding rather anything “breaking.”

It's very likely that I misunderstood the diff. I thought the optional `newScope` attribute defaulted to a `throw`, making it effectively mandatory and forcing every usage of `packagesFromDirectoryRecursive` to define a scope.
