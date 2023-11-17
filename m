From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Fri, 17 Nov 2023 10:38:22 +0000
Message-ID: <268067.c1816129336@nixpkgs.nixlore.dev>
In-Reply-To: <268067@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#issuecomment-1816129336
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and of course it's a mass rebuild because `optionalString false` returns an empty string, which is different from an empty LDFLAGS. If we proceed with this I guess I'll have to split the workaround removal (or move everything to staging).
