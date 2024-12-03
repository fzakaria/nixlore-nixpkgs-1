From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs hang in unstable: need to disable XIM
Date: Tue, 03 Dec 2024 18:25:12 +0000
Message-ID: <361457.c2515290822@nixpkgs.nixlore.dev>
In-Reply-To: <361457@nixpkgs.nixlore.dev>
References: <361457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361457#issuecomment-2515290822
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when an input method crashes for some reason

Presumably, the root cause is the crash of your input method ibus.  We should fix that instead.
