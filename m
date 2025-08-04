From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Mon, 04 Aug 2025 12:38:20 +0000
Message-ID: <362352.c3150500254@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-3150500254
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ramblurr I kinda lost interest in this PR tbh. Switched to mpv, it has its own quirks, but generally work for me (until it doesn't, e.g. stupid floating precision issues when changing playback speed).

I think the next step would be to make build logs as similar as possible to what Ubuntu PPA has, this maybe would fix all the issues with missing dependencies. VLC's build system is a mess. Anyone, feel free to continue my work

Also would like to mention this bug report (which is a blocker for me)
https://code.videolan.org/videolan/vlc/-/issues/28922#note_467324

Maybe it worth investigating packaging VLC from binary?
