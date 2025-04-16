From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix LightDM being unable to launch UWSM wayland sessions
Date: Wed, 16 Apr 2025 11:00:37 +0000
Message-ID: <398809.rc2046681041@nixpkgs.nixlore.dev>
In-Reply-To: <398809.rc2044424476@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev> <398809.rc2044424476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809#discussion_r2046681041
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lightdm-sway.nix b/nixos/tests/lightdm-sway.nix

UWSM provides a unified way of booting wayland compositors, so in the end it doesn't matter which one you test. Though the test could be renamed to `lightdm-uwsm` to reflect that.
