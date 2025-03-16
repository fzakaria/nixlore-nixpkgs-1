From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Sun, 16 Mar 2025 18:43:01 +0000
Message-ID: <390192.c2727587188@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2727587188
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one way could be to see if `pkgs.hostPlatform.config == pkgs.buildPlatform.config`, but that just checks for cross-compilation, not emulation.
