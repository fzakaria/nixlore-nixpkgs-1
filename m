From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Tue, 10 Jun 2025 21:00:39 +0000
Message-ID: <415640.r2915024842@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#pullrequestreview-2915024842
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: My stance on this is:

like the PR author intended, we could merge the update. If rebuild `switch`, `boot`, `test` work almost identically and are stable.
Merging this intentionally will "force" the unstable users to test the new backend, which should produce more bug reports and that'll eventually lead to full stability. Then we can get rid of old script.

If we keep the current status quo however, achieving full stability will take a LOT more time.
