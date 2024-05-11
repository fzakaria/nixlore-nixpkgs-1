From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Sat, 11 May 2024 12:06:15 +0000
Message-ID: <299456.c2105715944@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#issuecomment-2105715944
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this essentially undoing [18363ca](https://github.com/NixOS/nixpkgs/commit/18363cad97e994b5c30c8271e7cffef0fe1c82a1)? It seems to me that now you're always setting the console with systemd initrd.

I still really want to fix this, as it's causing me trouble but don't know how to proceed. Can someone more familiar with these modules give some pointers on how to resolve this?
