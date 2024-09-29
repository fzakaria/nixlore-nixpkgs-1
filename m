From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us-6.2.0.1855 fails to display "Schedule" window and sidebar stuck "Loading sidebar"
Date: Sun, 29 Sep 2024 01:07:46 +0000
Message-ID: <344931.c2381045335@nixpkgs.nixlore.dev>
In-Reply-To: <344931@nixpkgs.nixlore.dev>
References: <344931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344931#issuecomment-2381045335
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @unode!

It's not clear from your issue description, which Zoom version worked for you before, regarding "Schedule" and sidebar?
And also out of curiosity, did the screen share work if you're on Wayland?

For me none of the versions newer than 6.0.2.4680 (6.1.something) actually worked.

I guess the naming suggests that `ZoomWebviewHost` binary and the sidebar _should_ somehow be related, but, unfortunately, its successful or failed startup doesn't seem to directly affect the issue with "Schedule" and the sidebar.

I've managed to fix the errors visible in the log file using the latest version 6.2.3.2056 – "Schedule" window still doesn't open and the sidebar doesn't load.

Flathub's version 6.2.2.2028 also has the same problem.
