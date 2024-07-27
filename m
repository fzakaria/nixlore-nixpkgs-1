From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: drop nvidia-vaapi-driver from 32bit drivers
Date: Sat, 27 Jul 2024 18:58:20 +0000
Message-ID: <330455.c2254228026@nixpkgs.nixlore.dev>
In-Reply-To: <330455@nixpkgs.nixlore.dev>
References: <330455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330455#issuecomment-2254228026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that nvidia-vaapi-driver has no uses other than Firefox?

Also gstreamer and vlc is almost certainly 64bit. The only 32 bit applications I know which are frequently used on NixOS are wine and steam.

> Maybe try conditionally enabling the 32 bit package instead?

We don't really support i686 standalone anyway, so there is no real point.
