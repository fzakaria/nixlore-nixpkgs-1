From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: copy over fixes from electron-source, remove no longer needed version conditionals
Date: Fri, 21 Feb 2025 14:01:30 +0000
Message-ID: <383706.c2674630526@nixpkgs.nixlore.dev>
In-Reply-To: <383706@nixpkgs.nixlore.dev>
References: <383706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383706#issuecomment-2674630526
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToasterUwU how did you test the PR?

I only just noticed that I forgot a `--impure` in `nix run`. Meaning if you used flakes as suggested in https://github.com/NixOS/nixpkgs/issues/380429#issuecomment-2672212315, you may be running Vesktop under XWayland, which might not work all that great.

Also, uh, do you have `NIXOS_OZONE_WL` set?
