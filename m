From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Wed, 12 Jun 2024 12:35:08 +0000
Message-ID: <318274.c2162897846@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2162897846
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemo-C if you're using the Hyprland HM module, it should already start `graphical-session.target`, by starting `hyprland-session.target` https://nix-community.github.io/home-manager/options.xhtml#opt-wayland.windowManager.hyprland.systemd.extraCommands
