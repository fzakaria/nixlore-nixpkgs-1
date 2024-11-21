From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Thu, 21 Nov 2024 10:42:40 +0000
Message-ID: <357463.c2490763737@nixpkgs.nixlore.dev>
In-Reply-To: <357463@nixpkgs.nixlore.dev>
References: <357463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357463#issuecomment-2490763737
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, curiously (at least for me) is that if i try to install calibre temporarily like this:
```
nix shell nixpkgs#calibre
```
It works.
