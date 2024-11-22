From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enzyme: init at 0.0.165
Date: Fri, 22 Nov 2024 17:32:16 +0000
Message-ID: <319163.c2494382012@nixpkgs.nixlore.dev>
In-Reply-To: <319163@nixpkgs.nixlore.dev>
References: <319163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319163#issuecomment-2494382012
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just an internal ofborg error. You can restart the build by tagging ofborg like below

> error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory

@ofborg build enzyme
