From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Fri, 09 May 2025 06:48:55 +0000
Message-ID: <402787.c2865344740@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#issuecomment-2865344740
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC the reason Pipewire even has this selection logic is that 0.3 is available on some platforms where 1.0+ is not. What happens to that in 2.1?

2.1 should support all the platforms that 0.3/1.0+ support. `meta.platform` of v2.1 is set to `platforms.all` . 

> Also, why are we keeping 1.0 around if nothing is using it?

Yes, we can remove 1.0. Maybe this pr should be in draft because solution to v0.3 is not decided yet.
