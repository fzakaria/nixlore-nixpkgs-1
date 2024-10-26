From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed editor ldconfig issue
Date: Sat, 26 Oct 2024 22:36:33 +0000
Message-ID: <350810.c2439756612@nixpkgs.nixlore.dev>
In-Reply-To: <350810@nixpkgs.nixlore.dev>
References: <350810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350810#issuecomment-2439756612
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @deng232 How did you solve this? i have the same issue

![xkcd 979: Wisdom of the Ancients](https://imgs.xkcd.com/comics/wisdom_of_the_ancients.png)

They were referring to our `zed-editor.fhs` wrapper which is already included in nixpkgs, instead of defining their own fhs wrapper.
