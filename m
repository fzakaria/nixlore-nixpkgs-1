From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/pulseaudio:_don't_create_config_file_or_e?= =?utf-8?q?nable_avahi_when_pulse=E2=80=A6?=
Date: Tue, 05 Dec 2023 20:08:49 +0000
Message-ID: <263661.c1841539338@nixpkgs.nixlore.dev>
In-Reply-To: <263661@nixpkgs.nixlore.dev>
References: <263661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263661#issuecomment-1841539338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this on a pipwire machine with plasma5 for a while and didn't notice anything different.

If pipewire was using this file it was definitely unintended as it enforces turning of pulseaudio.

The extraConfig might have been read but I would classify this as unintended side effects.
