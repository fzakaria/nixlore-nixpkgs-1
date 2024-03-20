From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 16:44:36 +0000
Message-ID: <293838.c2010031157@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2010031157
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then nothing hinders a Gemini link.

honestly, fine.  allow gemini, or ipfs, or whatever.  it shouldn't be too difficult for users of this field to proxy that over http, i guess.

can we at least say "https links are preferred when available"?  but it has to be a browsable tree, no linking to tarballs, that can go in `downloadPage` if necessary.
