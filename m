From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {asymptote,texlive.bin.xindy}: build binaries without docs and other tex files
Date: Mon, 08 Apr 2024 19:34:21 +0000
Message-ID: <302353.c2043509551@nixpkgs.nixlore.dev>
In-Reply-To: <302353@nixpkgs.nixlore.dev>
References: <302353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302353#issuecomment-2043509551
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This separately commits to updating asymptote more slowly, right?

True. An alternative could be to use texlive-specific overrides in `texlive.bin.asymptote`, to keep that version locked to whatever is distributed by TeX Live, but allow the top level asymptote to stay close to upstream.
