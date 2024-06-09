From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop fails to launch
Date: Sun, 09 Jun 2024 11:46:37 +0000
Message-ID: <283144.c2156459660@nixpkgs.nixlore.dev>
In-Reply-To: <283144@nixpkgs.nixlore.dev>
References: <283144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283144#issuecomment-2156459660
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue has started to occur as well with `signal-desktop` a few weeks back (maybe months?—I’ve been quite busy), likely following an Electron update on their side.

Unfortunately I had a quick look in the Electron tracker and there seem to be no issues reported. I don’t really know either how to report this issue upstream since it would likely imply reproducing the issue outside of an app, but I’m not building Electron applications myself. It’s likely some niche edge case we’re into.
