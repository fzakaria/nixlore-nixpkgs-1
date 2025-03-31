From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Mon, 31 Mar 2025 08:27:06 +0000
Message-ID: <383869.c2765490286@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2765490286
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi [@3pleX-dev](https://github.com/3pleX-dev) . I have gone through it and you are right. But I don't really think we can edit the source file as other distributions are using it.

In this case, I could imagine other distributions would also like the package to be reproducible, so this change might also be interesting for 'upstream'.

You could make the change and prepare a 'patch' file which we can include in nixpkgs, while at the same time also proposing the change 'upstream'.
