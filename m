From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the default Firefox installation in Gnome ISO to ease nixos new users.
Date: Mon, 01 Apr 2024 22:45:18 +0000
Message-ID: <300577.c2030704442@nixpkgs.nixlore.dev>
In-Reply-To: <300577@nixpkgs.nixlore.dev>
References: <300577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300577#issuecomment-2030704442
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About to clarify that `programs.firefox` requires you to have home-manager installed.

You might have missed that there is also a [programs.firefox](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.enable) in nixos since quite some time, so there is no need for HM to enable at least native message host modules, so I think that the overall template improvement here to use the module is quite valid, so that users peek for the module here
