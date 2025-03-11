From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <https://search.nixos.org/options> does not show related packages
Date: Tue, 11 Mar 2025 09:34:58 +0000
Message-ID: <388922.c2713346558@nixpkgs.nixlore.dev>
In-Reply-To: <388922@nixpkgs.nixlore.dev>
References: <388922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388922#issuecomment-2713346558
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[all xorg packages starting with xf86video](https://search.nixos.org/packages?channel=24.11&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22xorg%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=xf86video) are video drivers for X11.

I.e. if you want to include the `xorg.xf86videonouveau` driver you should specify `[ "nouveau" ]`.
