From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: gdctl missing from PATH, but binary is in nix store
Date: Fri, 03 Jul 2026 18:36:34 +0000
Message-ID: <416824.c4878653948@nixpkgs.nixlore.dev>
In-Reply-To: <416824@nixpkgs.nixlore.dev>
References: <416824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416824#issuecomment-4878653948
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure that this is a bug.

The fact that I enabled GNOME does not automatically mean that I want _all_ of its executables on my path. If you want to use mutter-specific executables, add `mutter` to your `environment.systemPackages`, or `nix profile add nixpkgs#mutter`, or `nix shell nixpkgs#mutter --command gdctl`.
