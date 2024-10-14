From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Mon, 14 Oct 2024 15:44:46 +0000
Message-ID: <348345.c2411638280@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2411638280
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I launch with `GTK_DEBUG=interactive`, go into `MyApplication`, find the window object in properties, and then go into the properties and toggle `visible` to `true` then the window shows up.

Can confirm this solves the issue for me.
