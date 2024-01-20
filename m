From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: enable wayland driver build by default
Date: Sat, 20 Jan 2024 19:01:35 +0000
Message-ID: <282290.c1902240809@nixpkgs.nixlore.dev>
In-Reply-To: <282290@nixpkgs.nixlore.dev>
References: <282290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282290#issuecomment-1902240809
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/0ca47b7e27f08b07ca5bdece3a8fe9a37a60644f/pkgs/applications/emulators/wine/base.nix#L49

Will add -wayland to pname for all packages with waylandSupport flag set, which shouldn't be the case for staging/unstable right?
