From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Failed to update prerender cache
Date: Wed, 01 Oct 2025 17:58:35 +0000
Message-ID: <328621.c3357472796@nixpkgs.nixlore.dev>
In-Reply-To: <328621@nixpkgs.nixlore.dev>
References: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621#issuecomment-3357472796
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to note that this is still happening for me, using current nixpkgs-unstable:
```
Oct 01 10:46:40 vulcan homepage-wrapper[876726]: [2025-10-01T17:46:40.619Z] warn: Failed to update prerender cache for /en [Error: EROFS: read-only file system, open '/nix/store/j26c9nkybnzh89xc8brs8spqhqy52lk6-homepage-dashboard-1.4.6/share/homepage/.next/server/pages/en.html'] {
Oct 01 10:46:40 vulcan homepage-wrapper[876726]:   errno: -30,
Oct 01 10:46:40 vulcan homepage-wrapper[876726]:   code: 'EROFS',
Oct 01 10:46:40 vulcan homepage-wrapper[876726]:   syscall: 'open',
Oct 01 10:46:40 vulcan homepage-wrapper[876726]:   path: '/nix/store/j26c9nkybnzh89xc8brs8spqhqy52lk6-homepage-dashboard-1.4.6/share/homepage/.next/server/pages/en.html'
Oct 01 10:46:40 vulcan homepage-wrapper[876726]: }
```
