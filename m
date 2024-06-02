From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Sun, 02 Jun 2024 16:39:24 +0000
Message-ID: <316695.c2143935172@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2143935172
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mount bcachefs root (with UUID) in systemd-stage-1 does not even work on my system. Is it working for you?

I am using a pretty [simple setup](
https://github.com/JohnRTitor/nix-conf/blob/hyprland/default-host/hardware-configuration.nix#L20-L23) with `defaults` and `noatime` mount options.
