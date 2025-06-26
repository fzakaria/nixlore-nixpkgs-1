From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] thunderbird-latest: 138.0.1 -> 139.0.2
Date: Thu, 26 Jun 2025 17:47:44 +0000
Message-ID: <418647.c3009306077@nixpkgs.nixlore.dev>
In-Reply-To: <418647@nixpkgs.nixlore.dev>
References: <418647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418647#issuecomment-3009306077
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the complication here is that 24.11 does not have the patches for clang (because noone's tried supporting darwin in 24.11 yet?), so the cherry-pick isn't perfectly clean, even though it was picked automatically.

I didn't know that this case was possible, interesting... I always thought as soon as it doesn't apply cleanly, it will not even open the PR.
