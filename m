From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Tue, 10 Sep 2024 06:51:41 +0000
Message-ID: <340778.c2339813913@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#issuecomment-2339813913
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix for the issue is nice, but it's a tricky call as to whether it's worth it for the evaluation time increase. I'm on the edge!

Yah, expected that a fix would hit performance...

> We probably at least should find a way to warn people affected by #338227, because an empty folder is invisible to e.g. `git status` so people using `nix-build` will have no idea why their commands don't work when they "didn't change anything" >_>

Agree, maybe a warning would be enough, especially as more and more people are moving towards nix3, where this isn't an issue.
