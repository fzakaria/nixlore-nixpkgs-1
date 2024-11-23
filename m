From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake-injector: init at 06
Date: Sat, 23 Nov 2024 22:17:29 +0000
Message-ID: <358031.c2495671026@nixpkgs.nixlore.dev>
In-Reply-To: <358031@nixpkgs.nixlore.dev>
References: <358031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358031#issuecomment-2495671026
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working great. Thanks for packaging this! 

Only 'quirk' I see is Quake Injector will follow the symlink for the quake executable, for instance `/etc/profiles/per-user/keenan/bin/ironwail` becomes `../../../../../nix/store/nrhlaf3lyp4qwnhmi545a3zpyaqkgm1p-ironwail-0.8.0/bin/ironwail`. Not sure if there's anything you can do for the package here, but this will be a problem when these packages update and you have to change the engine executable.
