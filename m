From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 13:57:07 +0000
Message-ID: <338480.c2322904975@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322904975
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could probably also inherit the config as needed from `config.systemd.services.syncthing.serviceConfig`, I haven't tested that out though (and of course you'll have to not inherit settings unsupported by user services).
