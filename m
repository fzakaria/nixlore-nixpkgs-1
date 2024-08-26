From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix segfault on cleanup
Date: Mon, 26 Aug 2024 14:59:13 +0000
Message-ID: <337473.c2310425638@nixpkgs.nixlore.dev>
In-Reply-To: <337473@nixpkgs.nixlore.dev>
References: <337473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337473#issuecomment-2310425638
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the split!

I agree that this is an improvement on the status quo, but if we bump to the latest Git revision then we could carry 0 patches instead of 7. When I scanned [the commit log](https://git.savannah.gnu.org/cgit/patch.git/log/), the only change that seemed like it could be a backwards‐incompatible functionality change rather than a fix/clean‐up was https://git.savannah.gnu.org/cgit/patch.git/commit/?id=dce4683cbbe107a95f1f0d45fabc304acfb5d71a, which we’d have to deal with on the next upstream release anyway.

Plus, uh – [GNU Hurd support](https://git.savannah.gnu.org/cgit/patch.git/commit/?id=ff2317b2cbed2039ad440c8635c0e73bd0b68f61)?
