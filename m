From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.urwid: 2.4.3 -> 2.5.3
Date: Sat, 17 Feb 2024 14:59:06 +0000
Message-ID: <288996.c1950229791@nixpkgs.nixlore.dev>
In-Reply-To: <288996@nixpkgs.nixlore.dev>
References: <288996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288996#issuecomment-1950229791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qiling` fails as `capstone` and `unicorn` are still using `distutils`. `stig` is broken for a while already.
