From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Tue, 28 Apr 2026 10:31:33 +0000
Message-ID: <299456.c4334412151@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#issuecomment-4334412151
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this essentially undoing [18363ca](https://github.com/NixOS/nixpkgs/commit/18363cad97e994b5c30c8271e7cffef0fe1c82a1)? It seems to me that now you're always setting the console with systemd initrd.

We only add the fonts if `cfg.font != null`, if I understand this module correctly, this does not undo 18363ca.
