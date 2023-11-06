From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run patchShebangs on the configure script when it's a file
Date: Mon, 06 Nov 2023 02:34:50 +0000
Message-ID: <265738.c1793991494@nixpkgs.nixlore.dev>
In-Reply-To: <265738@nixpkgs.nixlore.dev>
References: <265738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265738#issuecomment-1793991494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuilding the world with this; should be done in ~10 hours.

:+1: , I still have to add the treewide removal of the now unnecessary patchShebang's (where the configurePhase is not overriden)
