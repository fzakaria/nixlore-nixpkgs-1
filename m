From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 14:15:15 +0000
Message-ID: <335625.c2296687961@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296687961
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! @fufexan. Atleast `/etc/xdg/hypr/distro.conf` could be loaded always.

As for this PR, I believe this is ready as it is, for the initial support of UWSM.

- it allows login in to a UWSM wrapped Wayland session
- the Wayland compositor needs to be configured 
- the Wayland compositor's own module (like `programs.hyprland`) must be enabled as well/or the compositor needs to be in `environment.systemPackages`.
