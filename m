From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beeper_3.110.1_=E2=86=92_4.0.623?=
Date: Wed, 02 Apr 2025 22:29:41 +0000
Message-ID: <389967.c2773874026@nixpkgs.nixlore.dev>
In-Reply-To: <389967@nixpkgs.nixlore.dev>
References: <389967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2773874026
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing and explaining. Yes, I did read that the desktop app was based off of the Texts.com base, that didn't fully register until now. IIRC, the version (`4.0.522`) I originally tried to build on nix actually had a renamed binary (`beepertexts`), which is probably why I just changed the `pname` altogether. Your approach makes more sense.

Do you know how the updater script is supposed to be used? My guess is it's a shell script that's exposed to the executable when you click "Check for updates" - is that right?
