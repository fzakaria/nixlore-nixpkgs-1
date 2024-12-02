From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad failed to start with sddm
Date: Mon, 02 Dec 2024 13:54:18 +0000
Message-ID: <360936.c2511608303@nixpkgs.nixlore.dev>
In-Reply-To: <360936@nixpkgs.nixlore.dev>
References: <360936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360936#issuecomment-2511608303
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that using the default config can start, I'm adding xmobar to it and try again.

EDIT: adding xmobar actually works, despite the font is still messed up. I still need a way to look at the log to help me to find out the issue.

EDIT2: font problem is fixed with `fc-cache -r`, probably need to update the comment for the nerd-font update.
