From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 18:32:36 +0000
Message-ID: <338703.c2325187838@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2325187838
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I am happy to accept a bool flag as an override, `disableAutoUpdate` which will default to `false`. Turning it on would apply this. Current PR changes just forces the flag to user.

We disable the updates and notifications in firefox (and all other nagging programs) too, we should do the same in chrome by default (I don't think a option is necessary). https://github.com/NixOS/nixpkgs/blob/d60e6bf881502664ea203aed2057d46c2d012755/pkgs/applications/networking/browsers/firefox/common.nix#L399
