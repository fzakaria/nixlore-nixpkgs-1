From: "CuboidRaptor" <CuboidRaptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Dev Edition: Fails to set WM_CLASS correctly
Date: Sun, 04 May 2025 00:38:33 +0000
Message-ID: <404018.c2848882378@nixpkgs.nixlore.dev>
In-Reply-To: <404018@nixpkgs.nixlore.dev>
References: <404018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404018#issuecomment-2848882378
X-GitHub-Login: CuboidRaptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `MOZ_APP_REMOTINGNAME="firefox-devedition" firefox-devedition` seems to work on my end. I see you've already done that in `common.nix`.
I'm not sure if it's supposed to be set in bash, however running `echo "$MOZ_APP_REMOTINGNAME"` in terminal prints nothing.
