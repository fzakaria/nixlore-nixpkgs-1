From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-final -> 2025.20250603
Date: Thu, 03 Jul 2025 07:51:07 +0000
Message-ID: <413558.c3031251752@nixpkgs.nixlore.dev>
In-Reply-To: <413558@nixpkgs.nixlore.dev>
References: <413558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413558#issuecomment-3031251752
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave updating `texlive` a shot, but it seems like ConTeXt has been completely repackaged and isn't working anymore. I see mention of repackaging June 25 [here](https://git.texlive.info/texlive/commit/Master/tlpkg/bin?id=b0c372d63a7a0f884e98e0744f5850bd4bdb0337), but it looks like `context-texlive` disappears after [2025.06.07](https://texlive.info/tlnet-archive/2025/06/07/tlnet/archive/).
