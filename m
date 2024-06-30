From: "if-loop69420" <if-loop69420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Sun, 30 Jun 2024 15:36:07 +0000
Message-ID: <322396.c2198600290@nixpkgs.nixlore.dev>
In-Reply-To: <322396@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#issuecomment-2198600290
X-GitHub-Login: if-loop69420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very bottom of this page explains it https://github.com/YaLTeR/niri/wiki/Xwayland.

Basically launch xwayland-satellite and then run any program, that uses x11 like this: ```env DISPLAY=:0 <command>```.

Note: This project is very early into it's development and of course has some rough edges. Steam for example doesn't run very stable through xwayland-satellite on my machine.
