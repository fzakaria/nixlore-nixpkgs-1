From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exist-db: init at 6.3.0
Date: Sat, 08 Mar 2025 11:19:13 +0000
Message-ID: <386980.c2708216394@nixpkgs.nixlore.dev>
In-Reply-To: <386980@nixpkgs.nixlore.dev>
References: <386980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386980#issuecomment-2708216394
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After build, starting `result/bin/launcher` without arguments brings up an admin interface that lets me decide the data directory as well as admin account and some more settings - afterwards this fails however, because it tries to save those settings back to the nix store (which is of course not writable).

Is there a way to start this with a self written config file that direct all writes to a directory of my choosing?

If the configure screen is required, maybe adding a shell-tool that generates this config, and shows the command line I can use to then use it to start the server could be good?
