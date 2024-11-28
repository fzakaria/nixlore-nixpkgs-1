From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.discover
Date: Thu, 28 Nov 2024 00:04:27 +0000
Message-ID: <359592.c2505023368@nixpkgs.nixlore.dev>
In-Reply-To: <359592@nixpkgs.nixlore.dev>
References: <359592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359592#issuecomment-2505023368
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we discussed this and decided that keeping fwupd up to date is more important than the now-unmaintained qt5 version of discover, which I think will be removed from nixpkgs in the near future. 

I think the advice would be to switch to qt6.

CC @K900
