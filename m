From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 1.7.3 -> 1.7.13
Date: Wed, 10 Jan 2024 22:06:28 +0000
Message-ID: <280124.c1885814261@nixpkgs.nixlore.dev>
In-Reply-To: <280124@nixpkgs.nixlore.dev>
References: <280124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280124#issuecomment-1885814261
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the x86-64 version version bump is correct. It seems like it does not pick up the arm64 checksum change however.

Since that arm version has always been the pain maintaining, especially with the CI, and no one is using it, I think of dropping it for now. Would it be okay to first approve this PR, ignoring the ARM version, or should I first open a new PR to update the package to remove ARM support?
