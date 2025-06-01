From: "JoBoCl" <JoBoCl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sun, 01 Jun 2025 12:26:56 +0000
Message-ID: <393113.c2927144891@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2927144891
X-GitHub-Login: JoBoCl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that running either using Gnome on Xorg or through the command "env -u WAYLAND_DISPLAY Rack" immediately solved my issue (for Rack 2.6.0).
