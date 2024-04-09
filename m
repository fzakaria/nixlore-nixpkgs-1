From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {asymptote,texlive.bin.xindy}: build binaries without docs and other tex files
Date: Tue, 09 Apr 2024 05:26:52 +0000
Message-ID: <302353.c2044173897@nixpkgs.nixlore.dev>
In-Reply-To: <302353@nixpkgs.nixlore.dev>
References: <302353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302353#issuecomment-2044173897
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the difference is like one minor version most of the time, and asymptote in general is quite mature, so yet another option would be to have a synchronised «asymptote» thing everywhere, and `asymptote_latest` for those who happen to know what specific things they need from the latest version.
