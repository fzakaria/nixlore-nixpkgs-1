From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: Fix
Date: Sun, 26 Jan 2025 00:27:15 +0000
Message-ID: <376758.c2614149622@nixpkgs.nixlore.dev>
In-Reply-To: <376758@nixpkgs.nixlore.dev>
References: <376758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376758#issuecomment-2614149622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5944e51add42 Artturin/fixpvpcli protonvpn-cli: Fix

Your commit message should be more informative. I recommend `protonvpn-cli: fix crash at startup`

The commit descriptions should likewise be clearer.

> `ImportError: Typelib file for namespace 'GObject', version '2.0' not found`

I recommend `Prevents program crash at startup by adding python glib dependencies.`

---
Otherwise, this package seems no longer maintained and it should be removed in a future release. The homepage is a dead link and there is already a protonvpn-cli 2 package.
