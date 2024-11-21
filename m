From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Thu, 21 Nov 2024 21:13:10 +0000
Message-ID: <357774.c2492346672@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2492346672
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay. I’d recommend getting it from their Salsa GitLab which IIRC has stabler URLs. Or maybe we should just fetch the whole thing from Salsa, since Debian were basically always the upstream anyway and the actual tarball is gone.

Then we could apply the entire patchset; see e.g. https://github.com/NixOS/nixpkgs/pull/354257.
