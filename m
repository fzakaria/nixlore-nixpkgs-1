From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.80.113 -> 1.80.115
Date: Tue, 08 Jul 2025 17:33:01 +0000
Message-ID: <422895.c3049761927@nixpkgs.nixlore.dev>
In-Reply-To: <422895@nixpkgs.nixlore.dev>
References: <422895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422895#issuecomment-3049761927
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't rely on @r-ryantm for version bumps.

https://github.com/brave/brave-browser/releases/tag/v1.80.115 was released on `2025-07-01`, `nixpkgs-updates` happened to open this PR on `2025-07-06` and today is the `2025-07-08`.

Brave has 6 maintainers, one of which is committer, which we now require, for good reasons. And yet none of you cared enough to open a PR for a security critical release for almost a week.
And even after @r-ryantm did part of your work, `nixpkgs-merge-bot` wasn't used for who knows what reason.

Virtually every single Chromium stable release fixes security fixes, which also applies to Chromium-based browsers like Brave. And this time around, this happens to fix a zero-day with known exploits in the wild.

Browser security in nixpkgs besides Firefox and Chromium is just a damn joke.
