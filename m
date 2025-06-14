From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: not opening
Date: Sat, 14 Jun 2025 08:06:02 +0000
Message-ID: <416549.c2972460906@nixpkgs.nixlore.dev>
In-Reply-To: <416549@nixpkgs.nixlore.dev>
References: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549#issuecomment-2972460906
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Can confirm a few files, including `blivet-gui.desktop`, still have `/usr/bin/<something>` hardcoded.
- Cannot reproduce the failure on launch on non-NixOS GNOME with LVM installed.
