From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Sun, 20 Apr 2025 18:09:21 +0000
Message-ID: <399840.c2817279017@nixpkgs.nixlore.dev>
In-Reply-To: <399840@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#issuecomment-2817279017
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of the exwm module and how ad-hoc it is. Especially the closure management.

I'd propose the rework laid out in https://github.com/NixOS/nixpkgs/issues/99424#issuecomment-876715731 instead.
