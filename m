From: "ncn-ends" <ncn-ends@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node or yarn is broken on nixos-unstable, can't install pacakges, /bin/sh: bad interpreter: Text file busy
Date: Mon, 27 May 2024 17:09:52 +0000
Message-ID: <314713.c2133845438@nixpkgs.nixlore.dev>
In-Reply-To: <314713@nixpkgs.nixlore.dev>
References: <314713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314713#issuecomment-2133845438
X-GitHub-Login: ncn-ends
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem and `export UV_USE_IO_URING=0` worked for me as well. Thank you
