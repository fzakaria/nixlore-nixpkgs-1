From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic when boot.initrd.compressorArgs = [ "-9" ]; for "lz4" compressor
Date: Wed, 25 Oct 2023 15:40:52 +0000
Message-ID: <263215.c1779560595@nixpkgs.nixlore.dev>
In-Reply-To: <263215@nixpkgs.nixlore.dev>
References: <263215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263215#issuecomment-1779560595
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need `boot.initrd.compressorArgs = [ "-l" "-9" ];`
