From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 14 Nov 2024 16:04:23 +0000
Message-ID: <355416.c2476802020@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2476802020
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `WantedBy = "graphical-session.target"` has to go

If using UWSM is the only recommended solution for systemd support in Hyprland by upstream, we can remove `graphical-session.target` in its entirety from here.

I think we should start by adding a withUWSM option in Hyprland module, to make it easier for users and enable it by default later. I'll open a PR soon.
