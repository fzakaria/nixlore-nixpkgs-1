From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg crashes at startup, starting graphical session impossible
Date: Sun, 15 Dec 2024 20:44:41 +0000
Message-ID: <352328.c2544054115@nixpkgs.nixlore.dev>
In-Reply-To: <352328@nixpkgs.nixlore.dev>
References: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328#issuecomment-2544054115
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cxandru and @Shados, I changed the driver to "modesetting" and that fixed the issue for me as well.
