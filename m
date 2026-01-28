From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 03:57:14 +0000
Message-ID: <420528.c3808811345@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3808811345
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be named Godot.app

That should be fixed now.

> The Linux desktop file is also still included in share/, which doesn't break anything but is unnecessary.

I noticed that emacs has the xdg desktop file too.  I wonder if there's something that uses them on darwin.  Maybe people use `xdg-utils`?
