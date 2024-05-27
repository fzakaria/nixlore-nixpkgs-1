From: "eliraz-refael" <eliraz-refael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node or yarn is broken on nixos-unstable, can't install pacakges, /bin/sh: bad interpreter: Text file busy
Date: Mon, 27 May 2024 15:49:50 +0000
Message-ID: <314713.c2133735422@nixpkgs.nixlore.dev>
In-Reply-To: <314713@nixpkgs.nixlore.dev>
References: <314713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314713#issuecomment-2133735422
X-GitHub-Login: eliraz-refael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that using `export UV_USE_IO_URING=0` works and solves the issue for me, at least.
