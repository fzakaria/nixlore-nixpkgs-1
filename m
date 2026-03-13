From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend/resume loop on GNOME with `hardware.nvidia.powerManagement` enabled
Date: Fri, 13 Mar 2026 11:52:08 +0000
Message-ID: <336723.c4054555369@nixpkgs.nixlore.dev>
In-Reply-To: <336723@nixpkgs.nixlore.dev>
References: <336723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336723#issuecomment-4054555369
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will presumably be fixed with Gnome 50 [ to be released in a few days](https://release.gnome.org/calendar/), which [contains the fix](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/commits/50.rc?ref_type=tags) mentioned in [this comment above](https://github.com/NixOS/nixpkgs/issues/336723#issuecomment-3724194485).
