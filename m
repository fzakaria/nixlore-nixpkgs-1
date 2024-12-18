From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 10:04:21 +0000
Message-ID: <365890.c2550900113@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2550900113
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another fact I discovered is, Xen will just check the existence of `qemu-system-i386` against current directory, but will execute it from PATH anyway.
