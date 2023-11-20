From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: fix build, 1.12.13.0 -> 1.12.14.0
Date: Mon, 20 Nov 2023 20:06:45 +0000
Message-ID: <268670.c1819724606@nixpkgs.nixlore.dev>
In-Reply-To: <268670@nixpkgs.nixlore.dev>
References: <268670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268670#issuecomment-1819724606
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't really know how they work or what they're supposed to do, but the binaries seem to work for me on linux with some test files from the repo, or at least they don't crash. I don't have a darwin system to test on, and the maintainer doesn't look to have been active in a while. Maybe @wegank who has added it can take a look?
Otherwise, I guess we could just disable that again so it works on linux at least.
