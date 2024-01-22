From: "gkapfham" <gkapfham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Mon, 22 Jan 2024 15:59:30 +0000
Message-ID: <263108.c1904309445@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1904309445
X-GitHub-Login: gkapfham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @b-rodrigues, I've been using `quarto` on Arch Linux for more than a year and I am currently trying to get it to work on NixOS. However, I'm running into a number of problems! For instance, I'm finding that my `quarto` program that I install from `nixpkgs` does not pick up the virtual environment that I create and then activate with either `pip` or `poetry`.

I am still trying to learn how to use NixOS so I hope that you don't mind me posting this question here. Basically, I'm wondering if you can give me an example of how to use the source code connected to this PR to see if I can get `quarto` working with the pre-release? Ultimately, I would like to test `quarto` with a very recent version on NixOS and if you can help, that would be very greatly appreciated. Thanks in advance!
