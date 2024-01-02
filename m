From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_apply_patch_to_fix_SplitPCM:_Dev?= =?utf-8?q?ice_argument_may_not_b=E2=80=A6?=
Date: Tue, 02 Jan 2024 19:49:14 +0000
Message-ID: <272991.c1874473477@nixpkgs.nixlore.dev>
In-Reply-To: <272991@nixpkgs.nixlore.dev>
References: <272991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272991#issuecomment-1874473477
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You only need update settings of pipewire or pulseaudio service. Other applications don't read ucm configs directly.

You can change theirs `package` option with recompiled original againts patches alsa/alsa-ucm-conf.

Or setup `ALSA_CONFIG_UCM2` env variable in those services to the new patched config. I think that it worked at leats with pulseaudio two years ago.
