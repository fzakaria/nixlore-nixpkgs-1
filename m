From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Thu, 20 Feb 2025 13:42:11 +0000
Message-ID: <382742.c2671538639@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2671538639
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`KDecoration2` is now called `KDecoration3` and this should be fixed upstream.

On a separate note, that's not the way to override the build either. `buildInputs` is for dependencies, not shell code.
