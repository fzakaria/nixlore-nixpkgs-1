From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openusd
Date: Sat, 08 Feb 2025 08:05:39 +0000
Message-ID: <380230.c2644713741@nixpkgs.nixlore.dev>
In-Reply-To: <380230@nixpkgs.nixlore.dev>
References: <380230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380230#issuecomment-2644713741
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Materialx is the cause here. There is a long standing issue (https://github.com/NixOS/nixpkgs/pull/326466#issuecomment-2293029160) which is why this package should _not_ be updated, yet.. @mweinelt you commited e4d1e54749df0eaed81325315cb381578d9d07ed which broke this (yet again). Could you please revert it (as we did in 27810f1018550870092a55707bf4e31598cd4d85) ?
