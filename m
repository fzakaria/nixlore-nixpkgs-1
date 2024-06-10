From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locked Screen with the plasma desktop (Intel/AMD) ISO cant get unlocked
Date: Mon, 10 Jun 2024 14:30:15 +0000
Message-ID: <318782.c2158527801@nixpkgs.nixlore.dev>
In-Reply-To: <318782@nixpkgs.nixlore.dev>
References: <318782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318782#issuecomment-2158527801
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity and accessibility, there's a couple workarounds in that reddit thread:

> A workaround is to go to a tty using e.g. ctrl+alt+f4, log in as the nixos user, and then use the command `loginctl unlock-session [your-session-id]`. If you don't know your session id, you can get it using `loginctl list-sessions`.

or

> Switch to a tty, set a password for the user `nixos` with `passwd` and then when you switch back to the lockscreen you can use that password to login.

Pick whichever you find easier
