From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chadwm
Date: Sat, 20 Jan 2024 05:08:14 +0000
Message-ID: <281587.c1901756034@nixpkgs.nixlore.dev>
In-Reply-To: <281587@nixpkgs.nixlore.dev>
References: <281587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281587#issuecomment-1901756034
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that is not how you install libraries, you must override the package itself that needs it.

Also you do not need an overlay, just use something like https://wiki.nixos.org/wiki/Dwm
