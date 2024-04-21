From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {asymptote,texlive.bin.xindy}: build binaries without docs and other tex files
Date: Sun, 21 Apr 2024 18:31:19 +0000
Message-ID: <302353.c2068157965@nixpkgs.nixlore.dev>
In-Reply-To: <302353@nixpkgs.nixlore.dev>
References: <302353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302353#issuecomment-2068157965
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the difference is like one minor version most of the time, and asymptote in general is quite mature, so yet another option would be to have a synchronised «asymptote» thing everywhere, and `asymptote_latest` for those who happen to know what specific things they need from the latest version.

@7c6f434c  I have finally implemented your asymptote suggestion using `finalAttrs`. Does the override approach look good?

Separately, I think having `asymptote` track upstream and `asymptote_texlive` track TeX Live is more appropriate. It's an easy swap.
