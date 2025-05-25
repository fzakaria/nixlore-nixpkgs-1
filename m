From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 17:52:06 +0000
Message-ID: <410837.c2907973932@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-2907973932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `sphinx-hoverxref` is archived upstream, but still being used by hypothesis, a very high profile package. The removal upstream is tracked in https://github.com/HypothesisWorks/hypothesis/issues/4347.

- `softlayer` removed then dependency on ptable in 2022. https://github.com/softlayer/softlayer-python/blob/85255be090414bfded09e6c2a36fb2d679369e87/CHANGELOG.md?plain=1#L162
