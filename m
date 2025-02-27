From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Thu, 27 Feb 2025 18:17:54 +0000
Message-ID: <385341.c2688746250@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2688746250
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I looked at out-of-repo usages of `.headers` and there seemed to be a couple of places that actually needed the tarball. The other usages just extract the tarball.

@yayayayaka what do you think, should we break the old usages in favor of a "friendlier" naming scheme? Or should we just use `.headers-extracted`/`.headers-unpacked`
