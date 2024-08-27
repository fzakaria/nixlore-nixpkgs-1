From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Steam with `programs.steam.enable` now fails due to path collision in `environment.systemPackages`
Date: Tue, 27 Aug 2024 22:29:41 +0000
Message-ID: <337768.c2313685350@nixpkgs.nixlore.dev>
In-Reply-To: <337768@nixpkgs.nixlore.dev>
References: <337768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337768#issuecomment-2313685350
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then use `environment.systemPackages = map lib.lowPrio config.services.udev.packages` or something if you want the udev package to lose out. Either way, this isn't something we're going to support.
