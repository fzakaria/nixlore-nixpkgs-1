From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.web: PHP errors show on web interface
Date: Mon, 06 Oct 2025 17:13:52 +0000
Message-ID: <417572.c3372914263@nixpkgs.nixlore.dev>
In-Reply-To: <417572@nixpkgs.nixlore.dev>
References: <417572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417572#issuecomment-3372914263
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see the workaround was as simple as putting `services.phpfpm.pools.zabbix.phpPackage = pkgs.php83;` into my local `configuration.nix`.

I hope you get your fix merged into NixOS soon!
