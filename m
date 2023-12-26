From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: stop using meta.homepage in fetcher
Date: Tue, 26 Dec 2023 01:10:11 +0000
Message-ID: <276530.c1869177035@nixpkgs.nixlore.dev>
In-Reply-To: <276530@nixpkgs.nixlore.dev>
References: <276530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276530#issuecomment-1869177035
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Would you be open to retarget this towards `staging` as well, since it is a zero-rebuild change and doesn't really fix any current regressions on -next?~~

Thanks for noticing and updating this!

Edit: Well I guess it doesn't matter either way. It's not like it'll hurt anything. I'll just double check in the staging channel if they're okay if I send it to the active -next iteration
