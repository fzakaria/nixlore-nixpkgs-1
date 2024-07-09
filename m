From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tesserocr: 2.6.3 -> 2.7.0
Date: Tue, 09 Jul 2024 14:44:30 +0000
Message-ID: <325839.c2217921870@nixpkgs.nixlore.dev>
In-Reply-To: <325839@nixpkgs.nixlore.dev>
References: <325839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325839#issuecomment-2217921870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea, it was reverted because the substitution did not longer apply. I fixed that and here we are.

If an apps needs an older version it can always use `packageOverrides` fwiw.
