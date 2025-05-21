From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 19:25:13 +0000
Message-ID: <409514.c2899000718@nixpkgs.nixlore.dev>
In-Reply-To: <409514@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#issuecomment-2899000718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also vendorizes lua, should we replace it with Nixpkgs' lua? I tried but wasn't able to get it working.

Depends, does the Darwin build need Lua? It looks like the Linux build worked fine without it?
