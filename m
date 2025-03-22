From: "badabing2005" <badabing2005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 20:43:19 +0000
Message-ID: <387750.c2745643881@nixpkgs.nixlore.dev>
In-Reply-To: <387750@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#issuecomment-2745643881
X-GitHub-Login: badabing2005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cjshearer thanks for the mention otherwise I wouldn't have known about this as I don't use NixPhase

I can add options to PixelFlasher, I just need to understand what exactly you want me to do.
For example, upon startup, if there is a deterministic way of knowing that PixelFlasher is running on NixOS and if the Android Platform Tools path is not yet set, to set it to: `<whatever>` either through query (shell command, if such query can read a value) or if it is going to be always the same to set it to that.
Would that need to happen on each run or only at first run when the value is not set yet?
Would that value be `/run/current-system/sw/bin/` ?
