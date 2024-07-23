From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Tue, 23 Jul 2024 07:33:31 +0000
Message-ID: <282317.rc1687571984@nixpkgs.nixlore.dev>
In-Reply-To: <282317.rc1687537894@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev> <282317.rc1687537894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#discussion_r1687571984
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix

I'm daily driving changes from this PR on my 24.05 machine and after resolving home-manager issue regarding some environment variables, I'm not seeing any weirdness without `pam_env.so`. If you think it is better to add the line, I'll do it.
