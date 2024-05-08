From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: run with --in-process-gpu flag
Date: Wed, 08 May 2024 00:45:18 +0000
Message-ID: <309975.c2099529900@nixpkgs.nixlore.dev>
In-Reply-To: <309975@nixpkgs.nixlore.dev>
References: <309975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309975#issuecomment-2099529900
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh I hate all the electron/chromium flags that exist with like no documentation lol, there's probably more applied in the Tetrio code itself that messes with all of this, I wonder if any of those could be the actual root cause of the issue.

Should we make sure that this doesn't cause any performance regressions on more systems without this issue?
