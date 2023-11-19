From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Sun, 19 Nov 2023 04:42:36 +0000
Message-ID: <268067.c1817744010@nixpkgs.nixlore.dev>
In-Reply-To: <268067@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#issuecomment-1817744010
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...and of course it's a mass rebuild because `optionalString false` returns an empty string, which is different from an empty LDFLAGS.

One of the many reasons to move towards `env = lib.optionalAttrs { LDFLAGS = ... }`...
