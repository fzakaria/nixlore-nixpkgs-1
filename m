From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: browser dock option missing
Date: Mon, 31 Mar 2025 14:16:54 +0000
Message-ID: <393285.c2766387831@nixpkgs.nixlore.dev>
In-Reply-To: <393285@nixpkgs.nixlore.dev>
References: <393285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393285#issuecomment-2766387831
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Browser support was fixed in #394827. With that, I confirmed browser docks are not available on Wayland but work in X11. This is an upstream issue.
