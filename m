From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: use cargoHash instead of cargoSha256
Date: Mon, 08 Jul 2024 18:52:19 +0000
Message-ID: <325597.c2214939977@nixpkgs.nixlore.dev>
In-Reply-To: <325597@nixpkgs.nixlore.dev>
References: <325597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325597#issuecomment-2214939977
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see – `inherit cargoHash;` was causing the error before.

Yeah, this was breaking `Check pkgs/by-name / check (pull_request_target)` for me in the other PR, so that should be good.

>  I have no idea why it’s still broken, though.

Hm. This is just because the base branch is still broken, I guess:

>  The branch this PR will merge in to does not cleanly evaluate, and so this PR
