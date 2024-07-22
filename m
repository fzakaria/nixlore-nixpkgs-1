From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc{6,7,8,9}: fix Darwin build failures on staging-next
Date: Mon, 22 Jul 2024 16:09:34 +0000
Message-ID: <329065.c2243324853@nixpkgs.nixlore.dev>
In-Reply-To: <329065@nixpkgs.nixlore.dev>
References: <329065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329065#issuecomment-2243324853
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `gcc8`, `gcc7` and others still have broken on aarch64-darwin set?

Only GCC 10 and newer (unofficially) support aarch64-darwin. GCC 10 is currently disabled in nixpkgs, but I’m not sure why. Fixing it would be out of scope for a staging-next PR, so ~~I’m leaving it alone~~ I’ll submit it as a separate PR targeting master.
