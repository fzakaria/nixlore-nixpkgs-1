From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add --enable-wayland-ime flag to NIXOS_OZONE_WL
Date: Thu, 25 Apr 2024 06:17:31 +0000
Message-ID: <306310.c2076448588@nixpkgs.nixlore.dev>
In-Reply-To: <306310@nixpkgs.nixlore.dev>
References: <306310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306310#issuecomment-2076448588
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wait, IME didn't work with vesktop wayland? LGTM :3

It in fact didn't and that annoyed me to no end :] Had to keep doing `vesktop --enable-wayland-ime &; disown %1` manually
