From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: fails to launch on wayland
Date: Wed, 15 Jan 2025 18:13:47 +0000
Message-ID: <374098.c2593636532@nixpkgs.nixlore.dev>
In-Reply-To: <374098@nixpkgs.nixlore.dev>
References: <374098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374098#issuecomment-2593636532
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know **winbox4** as of now does _not_ have **wayland** support.
On **wayland** it runs through **_xwayland_**.
I think your issue is with xwayland.
Try to run it with the environment variable DISPLAY set to 0
Like this: `DISPLAY=:0 WinBox`
If that does not work please comment the output here.
if it works you could set DISPLAY permanently by putting `export DISPLAY=:0` into your .bashrc
