From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wofi-emoji] line 5: wtype: command not found
Date: Sat, 06 Apr 2024 05:05:55 +0000
Message-ID: <301907.c2040968509@nixpkgs.nixlore.dev>
In-Reply-To: <301907@nixpkgs.nixlore.dev>
References: <301907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301907#issuecomment-2040968509
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even through wtype is listed as a dependency in wofi-emoji, wofi-emoji is [only a binary with emojis](https://github.com/Zeioth/wofi-emoji/blob/master/build.sh) but I might be wrong, it still built without it through, but I'm not a user of Wayland nor wofi-emoji so please let me know if it is really needed.

I'm sorry if I couldn't explain clearly.  What I meant is that the wofi-emoji does build and successfully gets installed but for it to actually work i.e copy the emoji to clipboard when selected, insert the emoji when selected doesnt work without wtype. If I run the wofi-emoji binary and try selecting any emoji it shows error that wtype is not found. I hope it's clear now.
