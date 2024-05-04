From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Sat, 04 May 2024 18:36:23 +0000
Message-ID: <306010.c2094341883@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2094341883
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#308358 and #308401 landed in their according channels by now.

#308383 and #308793 are essentially a no-op, so no need to fair for those two.

Please report future issues with `google-chrome` to the new `google-chrome` maintainer @jnsgruk.

Closing.

---
PS:

> Hello, just FIY, the same issue exists with Microsoft Edge (derivation `microsoft-edge-stable`) since they're using the same engine as Chrome

Please open a new issue and ping the `microsoft-edge-stable` maintainers.
