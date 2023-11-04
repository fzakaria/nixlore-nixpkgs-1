From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: fix cross
Date: Sat, 04 Nov 2023 02:10:50 +0000
Message-ID: <265009.c1793304451@nixpkgs.nixlore.dev>
In-Reply-To: <265009@nixpkgs.nixlore.dev>
References: <265009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265009#issuecomment-1793304451
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All U-Boots need to be built before merging a U-Boot PR.

Most likely openssl needs to be in both.
