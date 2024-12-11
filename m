From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRCT2 misses its changelog
Date: Wed, 11 Dec 2024 23:15:20 +0000
Message-ID: <315871.c2537394379@nixpkgs.nixlore.dev>
In-Reply-To: <315871@nixpkgs.nixlore.dev>
References: <315871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315871#issuecomment-2537394379
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be slightly related to #315875. OpenRCT2 has a list of directories where to look for files, sometimes being relative to the executable, sometimes not. I tried setting a `DOCDIR` manually or at least setting it to the correct output, but this does not changed a thing. As I have just written over at the other issue, more eyes are welcome.
