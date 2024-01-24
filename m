From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: khal
Date: Wed, 24 Jan 2024 02:23:27 +0000
Message-ID: <282910.c1907241971@nixpkgs.nixlore.dev>
In-Reply-To: <282910@nixpkgs.nixlore.dev>
References: <282910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282910#issuecomment-1907241971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be broken since #281721 but I did not bisect.

I can confirm that 5d49eb0352b634e13441e694d50ae8b9d951adc9 broke the test.

One solution would be to override the urwid version khal uses. I also suggest opening an upstream issue.
