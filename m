From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node or yarn is broken on nixos-unstable, can't install pacakges, /bin/sh: bad interpreter: Text file busy
Date: Sun, 26 May 2024 18:29:05 +0000
Message-ID: <314713.c2132321141@nixpkgs.nixlore.dev>
In-Reply-To: <314713@nixpkgs.nixlore.dev>
References: <314713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314713#issuecomment-2132321141
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe it's an issue with uring(?). 
Can you try using `export UV_USE_IO_URING=0` to confirm it?
