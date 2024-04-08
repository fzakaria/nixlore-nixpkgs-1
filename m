From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPX suport is broken in dosbox-x on Apple Silicon without --disable-shared configure key
Date: Mon, 08 Apr 2024 14:17:17 +0000
Message-ID: <302558.c2042877773@nixpkgs.nixlore.dev>
In-Reply-To: <302558@nixpkgs.nixlore.dev>
References: <302558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302558#issuecomment-2042877773
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-checked. Indeed it works on Linux. But it's broken on Darwin.

`ipxnet` command does not show up regardless of `ipx=true` setting.
