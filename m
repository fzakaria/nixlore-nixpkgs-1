From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Tue, 28 Nov 2023 14:52:23 +0000
Message-ID: <270432.c1830005217@nixpkgs.nixlore.dev>
In-Reply-To: <270432@nixpkgs.nixlore.dev>
References: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432#issuecomment-1830005217
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that possible to detect that at runtime, with something like [environment.loginShellInit](https://search.nixos.org/options?channel=unstable&show=environment.loginShellInit&from=0&size=50&sort=relevance&type=packages&query=shell)?
