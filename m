From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Fri, 09 May 2025 04:23:02 +0000
Message-ID: <402787.rc2080907406@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2079921129@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2079921129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2080907406
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix

Can we treat webrtc-audio-processing_0_3 as a separate package and keep it under `by-name/we/webrtc-audio-processing_0_3`? By that we can remove `webrtc-audio-processing_0_3` defination from `package.nix`.
