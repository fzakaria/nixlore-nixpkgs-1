From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Wed, 01 May 2024 20:38:28 +0000
Message-ID: <306010.c2089095034@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2089095034
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it a bit sad that nobody has come forth so far to maintain `google-chrome`.

I can help to untie `google-chrome` from the `chromium` derivation, to kick-start things, if that's the issue.

Honestly, I might do that either way, considering that if worse comes to worst, @r-ryantm (https://github.com/nix-community/nixpkgs-update) will simply auto-bump `google-chrome`.

And if not even @r-ryantm ends up bumping `google-chrome`, I'll have to resort to marking `google-chrome` as insecure using `meta.knownVulnerabilities`.

With all of that out of the way:
There is #308358 now, which bumps `chromium` and by proxy `google-chrome` to `124.0.6367.118`.

After this PR has been merged, it can be tracked using https://nixpk.gs/pr-tracker.html?pr=308358 (or similar).
It will also get backported to `23.11`.
