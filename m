From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings.libXNVCtrl: reconsider impure deployment
Date: Sun, 02 Jun 2024 22:38:23 +0000
Message-ID: <314289.c2144043877@nixpkgs.nixlore.dev>
In-Reply-To: <314289@nixpkgs.nixlore.dev>
References: <314289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314289#issuecomment-2144043877
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we confirm this to work, I'd suggest we move `libXNVCtrl` into a separate package in `pkgs/by-name`, except that we write it in a generic manner so that each variant of `nvidia_x11` can override it with different sources
