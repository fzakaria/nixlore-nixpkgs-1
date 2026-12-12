From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 17:52:48 +0000
Message-ID: <601430.c7656881411@nixpkgs.nixlore.dev>
In-Reply-To: <601430@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430#issuecomment-7656881411
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you may want to add `python3Packages.openexr` to `openexr`'s passthru.tests so this doesn't happen again
