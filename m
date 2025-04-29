From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 15:50:23 +0000
Message-ID: <402787.c2839411812@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#issuecomment-2839411812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, if one of your goals is to fix webrtc-audio-processing_{0_3,1} on loongarch64-linux, you can check if patches from the following commits apply (although PRs may need to target staging):

- For `webrtc-audio-processing_0_3`: https://gitlab.alpinelinux.org/alpine/aports/-/commit/b47f22e9a57ff4e25800ddfd6b761a560961a05c
- For `webrtc-audio-processing_1`: https://gitlab.alpinelinux.org/alpine/aports/-/commit/0630fa25465530c0e7358f00016bdc812894f67f
