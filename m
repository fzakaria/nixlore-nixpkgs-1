From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.25.0 -> 1.26.0
Date: Tue, 18 Jun 2024 21:13:12 +0000
Message-ID: <317826.c2176983664@nixpkgs.nixlore.dev>
In-Reply-To: <317826@nixpkgs.nixlore.dev>
References: <317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317826#issuecomment-2176983664
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm if this MR seems to be a longer process, would it be worthwhile to add the framework quirk as a post build hook?

See Section 6.1 in https://wiki.archlinux.org/title/Framework_Laptop_16

I can do it on my own machine but something tells me I am not the only nixos framework user.
