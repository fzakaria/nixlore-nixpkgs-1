From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Mon, 03 Jun 2024 07:31:26 +0000
Message-ID: <274161.c2144474255@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2144474255
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the scrutinising review and and helpful comments, @pbsds and @SuperSandro2000, very much appreciated!

For good measure I took the liberty to use `${lib.getBin perl}` instead of just `${perl}` for the replacement, would you agree that that's a good call?
