From: "KaylorBen" <KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Wed, 16 Oct 2024 19:02:35 +0000
Message-ID: <348822.c2417688647@nixpkgs.nixlore.dev>
In-Reply-To: <348822@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#issuecomment-2417688647
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's worth noting that this requires openrazer running. Maybe in the future create a module with an option `programs.razer-cli.enable` that will also enable openrazer? Not a blocker though this looks good to me.

Ye that could be a good idea, currently just a comment but that isn't user facing of course. Could also be an option within the ``hardware.openrazer`` module, although I'm not sure if that is more or less correct than creating a new module
