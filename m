From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sat, 05 Oct 2024 16:21:49 +0000
Message-ID: <265771.c2395107570@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2395107570
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dorion updated a few times since this PR was made. Its latest version is [v6.1.0](https://github.com/SpikeHD/Dorion/releases/tag/v6.1.0) and it has also started using Tauri v2 (since [v6.0.0](https://github.com/SpikeHD/Dorion/releases/tag/v6.0.0)), which lets it take advantage of `webkitgtk` compiled with webrtc support.

Also, would it be possible to override Dorion's `webkitgtk` dependency to be compiled with experimental features so it can support webrtc?
