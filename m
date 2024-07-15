From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 6.6.39 fails to mount /boot and setting up virtual console, freezing on startup
Date: Mon, 15 Jul 2024 07:58:05 +0000
Message-ID: <327048.c2227903677@nixpkgs.nixlore.dev>
In-Reply-To: <327048@nixpkgs.nixlore.dev>
References: <327048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327048#issuecomment-2227903677
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's not really much that the Nixpkgs kernel maintainers can do about this sort of thing, as our kernels are basically unmodified from upstream.  If you want to make progress on this, you should bisect the kernel and take it upstream.
