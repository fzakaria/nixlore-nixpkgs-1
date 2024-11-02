From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't launch Telegram on Cinnamon: Gtk-WARNING **: 22:14:48.808: Unable to locate theme engine in module_path: "murrine"
Date: Sat, 02 Nov 2024 13:47:54 +0000
Message-ID: <353111.c2452995874@nixpkgs.nixlore.dev>
In-Reply-To: <353111@nixpkgs.nixlore.dev>
References: <353111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353111#issuecomment-2452995874
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using GUI software from unstable channel on a stable nixos installation is not "that much" a supported configuration. Since gtk/qt all tend to load some plugins from the system, and fails to load them/crashes when there's a version mismatch, which is likely the cause of what you are seeing. Speaking of telegram-desktop specifically, we do allow and want to backport updates to the stable channel, see https://github.com/NixOS/nixpkgs/pull/342783, and it would be great if you can help testing it out.
