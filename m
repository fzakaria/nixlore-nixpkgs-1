From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Mon, 24 Mar 2025 06:54:58 +0000
Message-ID: <392492.c2747067809@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2747067809
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 XA may be old but the xf86videovmware DDX works really well with the virtual SVGA 3D graphics cards (Do one thing but do it right). Discontinuing it only because it is old does not convince me.

However, I think that we can agree that the current state of having a xf86videovmware driver without 3D support is a bad option.

~~I exposed the gallium-xa option in a new top-level parameter with the newest commits so that it can stay disabled as default for mesa. Can you live with that?~~

We can still discuss and decide to completely discontinue the vmware driver for 25.05 (with a warning that you should switch to the modesetting driver) in another pull request.
