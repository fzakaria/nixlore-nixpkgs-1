From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Sun, 05 May 2024 17:34:18 +0000
Message-ID: <309075.c2094888275@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2094888275
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break other programs that listen to sockets, most notably, Waybar. I'd have to backport the patches if needed. Unless there is a new release of Waybar before this PR is merged https://github.com/Alexays/Waybar/issues/3212
