From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Sun, 05 Jan 2025 20:15:04 +0000
Message-ID: <366966.c2571739007@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2571739007
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zed has an option to copy the zed-server executable from the source to target, so if that could be convinced to copy the locally-found zed server over, that should work.

As stated above, this wouldn't work as this binary would depend on nix store paths that do not exist on the target machine. You can create an upstream issue on Zed itself to produce a statically linked binary with musl libc which would likely work equally well on NixOS and other distros (including Alpine).
