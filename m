From: "virtualfuzz" <virtualfuzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-mime can't set default because qtpaths is not found
Date: Fri, 30 Aug 2024 09:21:58 +0000
Message-ID: <338263.c2320622129@nixpkgs.nixlore.dev>
In-Reply-To: <338263@nixpkgs.nixlore.dev>
References: <338263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338263#issuecomment-2320622129
X-GitHub-Login: virtualfuzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are my dotfiles: https://codeberg.org/Ash882/NixOS_dotfiles

It seems that adding [kdePackages.qtbase](https://search.nixos.org/packages?channel=unstable&show=kdePackages.qtbase&from=0&size=50&sort=relevance&type=packages&query=qtbase) to my packages fixes it.
