From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mahotas: remove freeimage dependency
Date: Sun, 28 Apr 2024 20:12:16 +0000
Message-ID: <293621.c2081638544@nixpkgs.nixlore.dev>
In-Reply-To: <293621@nixpkgs.nixlore.dev>
References: <293621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293621#issuecomment-2081638544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fact that freeimage requires patching to be used makes me reluctant to merge this. Could you perhaps gate the freeimage dependency behind a `withFreeimage` flag?
