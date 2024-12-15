From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tockler
Date: Sun, 15 Dec 2024 13:25:05 +0000
Message-ID: <365346.c2543873566@nixpkgs.nixlore.dev>
In-Reply-To: <365346@nixpkgs.nixlore.dev>
References: <365346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365346#issuecomment-2543873566
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project uses Yarn v2 lock files and unfortunately can't be built from source for now until https://github.com/NixOS/nixpkgs/pull/355053 lands. If there is a great need for this package then repacking the AppImage could be considered, but that should be avoided.
