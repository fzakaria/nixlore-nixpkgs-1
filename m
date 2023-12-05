From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/pulseaudio:_don't_create_config_file_or_e?= =?utf-8?q?nable_avahi_when_pulse=E2=80=A6?=
Date: Tue, 05 Dec 2023 23:37:26 +0000
Message-ID: <263661.r1766300961@nixpkgs.nixlore.dev>
In-Reply-To: <263661@nixpkgs.nixlore.dev>
References: <263661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263661#pullrequestreview-1766300961
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change it would make sense to remove the `systemWide` and `nonSystemWide` variables set at the top
