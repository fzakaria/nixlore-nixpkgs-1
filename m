From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Sat, 23 Aug 2025 22:10:54 +0000
Message-ID: <424174.r3148953472@nixpkgs.nixlore.dev>
In-Reply-To: <424174@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#pullrequestreview-3148953472
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall looks good although unfortunately needs a rebase - sorry about the delay.

(I don't have a strong opinion about the separation into two separate attrsets - seems Nixpkgs style is mostly to push the conditions down instead as with the previous code. This does result in a proliferation of essentially the same conditional but doesn't seem to be a big problem in practice, probably because individual packages are leaf nodes in Nixpkgs?)
