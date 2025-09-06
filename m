From: "drew-council" <drew-council@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Sat, 06 Sep 2025 21:53:40 +0000
Message-ID: <344427.c3263242032@nixpkgs.nixlore.dev>
In-Reply-To: <344427@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#issuecomment-3263242032
X-GitHub-Login: drew-council
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get any music or sound effects, and when I run the game from the terminal I get a log: `couldn't open dir` which might be related?

Having the same issues myself, will attempt to fix them.

>  The game also doesn't show in fuzzel (I assume other launchers but I haven't tried yet), so I have to launch it from the terminal.

On this version, Apotris does not really do a good job writing save files to a consistent place. On the next major version, my fix to this should go in, so then it would make more sense to make available as a desktop shortcut application.
