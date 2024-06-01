From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sat, 01 Jun 2024 17:04:27 +0000
Message-ID: <315827.c2143515567@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2143515567
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it to the common `wayland-session` module, so that other WMs can utilise this as well.
