From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 17:29:52 +0000
Message-ID: <354021.c2460378555@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021#issuecomment-2460378555
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? No other compositor module defines such an option, and there's nothing specific to niri for why you'd want to disable this portal.

Implementation looks good to me, and i do think this option makes sense, but i just don't see why it should be available in the niri module rather than being a more general wayland option, or at least part of all wayland compositors' modules equally? Do you have a particular use case where this is needed?
