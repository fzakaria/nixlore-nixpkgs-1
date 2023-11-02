From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: disable tests for pkgsStatic
Date: Thu, 02 Nov 2023 21:50:20 +0000
Message-ID: <265093.c1791586766@nixpkgs.nixlore.dev>
In-Reply-To: <265093@nixpkgs.nixlore.dev>
References: <265093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265093#issuecomment-1791586766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, for some reason I had LD_PRELOAD in my head and thought this wouldn't work anyway for static binaries, but that's not true.
