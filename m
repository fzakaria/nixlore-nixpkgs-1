From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-stem
Date: Mon, 12 Feb 2024 04:11:36 +0000
Message-ID: <288066.c1938042333@nixpkgs.nixlore.dev>
In-Reply-To: <288066@nixpkgs.nixlore.dev>
References: <288066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288066#issuecomment-1938042333
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch has been merged upstream and we are waiting for a bugfix release. On the other hand, it seems to me that:
- stem is [mostly unmaintained](https://stem.torproject.org/), and 
- qutebrowser only depends on stem through a userscript: https://github.com/qutebrowser/qutebrowser/blob/main/misc/userscripts/tor_identity. If stem breaks again we can simply remove it along with that userscript.
