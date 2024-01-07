From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Sun, 07 Jan 2024 22:26:01 +0000
Message-ID: <278277.c1880197934@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1880197934
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > kbfsfuse is suddenly failing to mount my kbfs directory on all of my systems. the error message that shows up in the logs when the service fails to start is `mount helper error: fusermount: mount failed: Operation not permitted`.
> 
> Mounting had stopped working for several weeks on my side, long before the certificate expired. I thought it was just me because there were no matching issues.

I only noticed an issue after the new year and my upgrade to 23.11, where those happened pretty close to each other. It was definitely working when I was on 23.05 immediately before Christmas as I use something which relies on the kbfs mount pretty much constantly.
