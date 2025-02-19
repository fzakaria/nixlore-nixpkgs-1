From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Wed, 19 Feb 2025 11:54:07 +0000
Message-ID: <375229.r2626562617@nixpkgs.nixlore.dev>
In-Reply-To: <375229@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#pullrequestreview-2626562617
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I'm including the udev rule already, but from my understanding you need to use `services.udev.packages` to install the rule from the package.

You're right. Not sure how I missed that in the code. Whoops!

Maybe add `meta.longDescription` and state to add the package to get the udev rule. Here's an [example](https://github.com/NixOS/nixpkgs/blob/73cf49b8ad837ade2de76f87eb53fc85ed5d4680/pkgs/by-name/rw/rwedid/package.nix#L39).

This package has been dangerous for me because now I'm looking into simracing. Help.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
