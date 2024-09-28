From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Sat, 28 Sep 2024 13:37:52 +0000
Message-ID: <340874.c2380643137@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2380643137
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird that the build doesn't fail with those enabled then. I guess we should add the systemd build-dep then, indeed. Sorry about that.
