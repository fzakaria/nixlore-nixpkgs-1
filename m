From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: pass --enable-wayland-ime to electron under wayland session with NIXOS_OZONE_WL=1
Date: Mon, 03 Jun 2024 21:47:35 +0000
Message-ID: <316993.c2146182941@nixpkgs.nixlore.dev>
In-Reply-To: <316993@nixpkgs.nixlore.dev>
References: <316993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316993#issuecomment-2146182941
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with adding the wayland-ime flag as long as it's gated behind some arg or envvar. Most likely `NIXOS_OZONE_WL` itself, same as the existing flags.
That being said I don't really have a setup to test it, as I only use sway
