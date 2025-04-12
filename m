From: "dasanibroto" <dasanibroto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw3-minecraft: Fix startup crash on Forge 1.20.1 on Wayland
Date: Sat, 12 Apr 2025 20:13:36 +0000
Message-ID: <378543.c2799023695@nixpkgs.nixlore.dev>
In-Reply-To: <378543@nixpkgs.nixlore.dev>
References: <378543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378543#issuecomment-2799023695
X-GitHub-Login: dasanibroto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, this seems to work for me after the fml.conf/ fml.toml changes.
Not sure if this is a regression as I cannot get the older patch to work, but sometimes fullscreening the application offsets mouse position (mouse at bottom left, interacts with center of the screen). Using hyprland with a fractional scaling of 1.6 at 3840x2160.
