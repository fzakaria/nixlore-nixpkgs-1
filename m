From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.zesty: init at 0.1
Date: Mon, 23 Jun 2025 02:07:25 +0000
Message-ID: <418849.c2994682801@nixpkgs.nixlore.dev>
In-Reply-To: <418849@nixpkgs.nixlore.dev>
References: <418849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418849#issuecomment-2994682801
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please add a update script
> 
> The source uses standard v-prefixed github releases, so @r-ryantm / nix-update should be able to handle it even without a script

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

> Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.

So I still think you need to add one.
