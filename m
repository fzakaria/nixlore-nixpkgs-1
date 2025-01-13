From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-desktopeditors: installed fonts not listed
Date: Mon, 13 Jan 2025 20:46:04 +0000
Message-ID: <373521.c2588163165@nixpkgs.nixlore.dev>
In-Reply-To: <373521@nixpkgs.nixlore.dev>
References: <373521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373521#issuecomment-2588163165
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be upstream: https://github.com/ONLYOFFICE/DocumentServer/issues/1859, looks like it doesn't like symlinks or something...

the wiki gives a [workaround](https://wiki.nixos.org/wiki/ONLYOFFICE#Troubleshooting), but it's basically just adding the font to your config and copying them into `~/.local/share/fonts`

there's probably a way to automate that though, like adding it as a script that gets run every rebuild...
