From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 03:47:16 +0000
Message-ID: <420528.c3808788721@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3808788721
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested f9d4b9f46310, it does produce an app bundle now, but it's named `godot_macos_editor.app` which causes Godot to appear as "godot_macos_editor" in the dock. It should be named `Godot.app`. The Linux desktop file is also still included in `share/`, which doesn't break anything but is unnecessary.
