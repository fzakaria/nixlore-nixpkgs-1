From: "vorporeal" <vorporeal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Tue, 27 Feb 2024 20:18:08 +0000
Message-ID: <290731.c1967522803@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1967522803
X-GitHub-Login: vorporeal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, Warp dev here!

As people have said above, might be better to use either the .deb or the pacman (.pkg.tar.zst) package, as they include some amount of information about package dependencies.  The AppImage was our pre-release packaging format, and we're keeping it around, but the other packages might be a better source format.
