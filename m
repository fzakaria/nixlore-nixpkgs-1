From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-mpv-shim: SVP intergration failed
Date: Wed, 02 Apr 2025 07:10:51 +0000
Message-ID: <393159.c2771541177@nixpkgs.nixlore.dev>
In-Reply-To: <393159@nixpkgs.nixlore.dev>
References: <393159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393159#issuecomment-2771541177
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try `jellyfin-mpv-shim.override { mpv = pkgs.svp.mpv; }`?

There are some modifications to the MPV in SVP in order to make it work.
