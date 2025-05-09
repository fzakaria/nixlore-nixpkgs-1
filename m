From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Fri, 09 May 2025 14:49:07 +0000
Message-ID: <402787.rc2081849040@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2079921129@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2079921129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2081849040
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix

> https://review.jami.net/c/jami-daemon/+/30037 looks like it might work?

Pass the build for `jami-daemon` by applying this patch and do some modifies to configure.ac (because jami in nixpkgs use autoconf/automake but not cmake) when set v2.1 as jami's input. Thank you for your message!
