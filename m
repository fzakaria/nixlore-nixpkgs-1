From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 14 Nov 2024 15:53:27 +0000
Message-ID: <355416.c2476772220@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2476772220
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`WantedBy = "graphical-session.target"` has to go. If there's any systemd user not willing to transition to uwsm, they will need to use `exec-once = systemctl --user start hypridle`. This is a breaking change and has been/will be marked as such.
