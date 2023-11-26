From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Sun, 26 Nov 2023 03:25:54 +0000
Message-ID: <270028.c1826478215@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1826478215
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this issue but finding qt plugins from `PATH` is not really a good idea. Shall we just add some document around adding profile paths to `QT_PLUGIN_PATH` for working around this, just like what the nixos module does.
