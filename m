From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imhex: Does not build with wayland support
Date: Sat, 08 Feb 2025 16:57:48 +0000
Message-ID: <380352.c2645843561@nixpkgs.nixlore.dev>
In-Reply-To: <380352@nixpkgs.nixlore.dev>
References: <380352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380352#issuecomment-2645843561
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When run on Hyprland, imhex does not support fractional scaling, indicating that it is using Xwayland.

That's not what that means. Did you actually check if it's running under xwayland or not?
On my system it runs under native wayland.

And as https://github.com/WerWolv/ImHex/issues/1941#issuecomment-2446252019 mentioned, glfw 3.4 (which is the version on unstable) supports both x and wayland.
