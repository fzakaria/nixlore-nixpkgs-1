From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Tue, 29 Apr 2025 07:05:32 +0000
Message-ID: <401730.c2837714849@nixpkgs.nixlore.dev>
In-Reply-To: <401730@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#issuecomment-2837714849
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, seriously, what you're doing here is a packet of broken stuff. `rospkg` as a python module is deeply rooted in the infrastructure of `ros` and fundamentally important if you want to build `ament_cmake` for example. `rosversion` is a program from the ros1 era. Official support for ros1 will be discontinued in the middle of next month. From then on, `rosversion` will in fact never be developed or used again. `rospkg` will continue to be maintained as the underlying dependencies evolve. Can't we just take `rosversion` away again? It doesn't work anyway.
