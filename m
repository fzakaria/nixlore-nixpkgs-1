From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Random crashes since upgrading to 23.11
Date: Sun, 07 Jan 2024 14:15:30 +0000
Message-ID: <274999.c1880071929@nixpkgs.nixlore.dev>
In-Reply-To: <274999@nixpkgs.nixlore.dev>
References: <274999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274999#issuecomment-1880071929
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the above, the crashes from the OP came back yesterday. After getting 6 crashes in a row doing the same things post-login during a pair programming meetup, I had to give up on my graphical setup. I'll just list what I did after logging in:

- launch `protonmail-bridge` in `kitty`
- launch `thunderbird`
- switch workspace to the right
- launch `element-desktop`
- launch `discord` and join a call
- press alt-tab
- crash

Any suggestion for what I could do to provide more details would still be appreciated, because I know this isn't super helpful so far. Syslogs don't seem to have any details as-is, just a message that gala crashes along with the normal assertion failures.
