From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Tue, 13 Feb 2024 05:45:41 +0000
Message-ID: <286503.c1940463779@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-1940463779
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my approach was to override the jellyfin packages `jellyfin-web` to change that file before its copied to `$out` in the install phase.. that just _feels_ stupid.

That's a pretty common approach. (If you want to avoid the needless JS bundling and whatnot, make a separate derivation that copies the compiled jellyfin-web as well as your modified config to `$out`.)
