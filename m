From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_osu-lazer/osu-lazer-bin_2024.906.2_?= =?utf-8?q?=E2=86=92_2024.1009.1?=
Date: Sat, 12 Oct 2024 06:52:51 +0000
Message-ID: <348037.c2408425498@nixpkgs.nixlore.dev>
In-Reply-To: <348037@nixpkgs.nixlore.dev>
References: <348037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348037#issuecomment-2408425498
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update was done in https://github.com/NixOS/nixpkgs/pull/347450, but then they changed the AppImage files multiple times for the existing release (rather than making a new release), so we also need to wait for these PR: https://github.com/NixOS/nixpkgs/pull/347689, https://github.com/NixOS/nixpkgs/pull/347784.

The 2024.1009.1 update should land in unstable in about a week, until then you can launch it with `NIXPKGS_ALLOW_UNFREE=1 nix run github:gepbird/nixpkgs/osu-lazer-bin-fix-hash-again#osu-lazer-bin --impure`
