From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Tue, 27 Feb 2024 14:56:35 +0000
Message-ID: <290731.c1966735900@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1966735900
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two weird issues with this:
* I can't use `sudo`.
* I can't use `git` with SSH.

I assume this has something to do with my usage of Yubikeys for PAM auth and my SSH key and this terminal maybe running in a sandbox that doesn't have access to them.

Haven't investigated much further, as this terminal also breaks my `zsh` completions, makes browsing manpages annoying by always hiding the first line that i search for, and interacts weird with `tty-share`.

I don't particularly care about the AI or snippet parts either, so went back to wezterm ^^;

Functionality seems OK otherwise.
