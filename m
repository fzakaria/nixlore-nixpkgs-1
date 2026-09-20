From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for disabling X11 or Wayland sessions
Date: Sun, 20 Sep 2026 16:24:56 +0000
Message-ID: <382463.c5751060008@nixpkgs.nixlore.dev>
In-Reply-To: <382463@nixpkgs.nixlore.dev>
References: <382463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382463#issuecomment-5751060008
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's annoying when using `nix-build -A config.system.build.isoImage` to build iso file, I have to manually check all imported nix files to delete xserver. I hope you'll delete xserver configuration in isoImage base.
