From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Thu, 03 Apr 2025 22:32:25 +0000
Message-ID: <292632.c2777140803@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-2777140803
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still seeing this occur on unstable at the moment. The original "fix" of running `rm ~/.cache/ksycoca*` when I need to force an update has worked for me. `xdg-desktop-menu forceupdate` seems to do nothing. I am unsure of what to do to debug it past that.
