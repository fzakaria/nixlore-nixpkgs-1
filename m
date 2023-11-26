From: "SpinFast" <SpinFast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.camelot: enable tests and fix runtime error
Date: Sun, 26 Nov 2023 14:01:32 +0000
Message-ID: <266696.c1826792468@nixpkgs.nixlore.dev>
In-Reply-To: <266696@nixpkgs.nixlore.dev>
References: <266696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266696#issuecomment-1826792468
X-GitHub-Login: SpinFast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is absolutely needed to make camelot work, thanks! I just ran into this after trying to use it to parse a pdf. Is it possible the poppler backend could also be supported? I get that requires probably a few additional python deps... when I try it it says it needs pdftopng
