From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {asymptote,texlive.bin.xindy}: build binaries without docs and other tex files
Date: Sun, 21 Apr 2024 19:25:28 +0000
Message-ID: <302353.c2068173041@nixpkgs.nixlore.dev>
In-Reply-To: <302353@nixpkgs.nixlore.dev>
References: <302353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302353#issuecomment-2068173041
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Separately, I think having `asymptote` track upstream and `asymptote_texlive` track TeX Live is more appropriate. It's an easy swap.

Better: `asymptote` tracks upstream, and `texlive.bin.asymptote` overrides to the TeX Live version + uses the TeX Live containers for sty and docs. I have made the change, so that we don't break the new `by-name` rules.

To prove that it works, I have also updated the top level `asymptote` to 2.89.
