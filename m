From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix LightDM being unable to launch UWSM wayland sessions
Date: Tue, 15 Apr 2025 12:34:52 +0000
Message-ID: <398809.rc2044424476@nixpkgs.nixlore.dev>
In-Reply-To: <398809.patch.ba5259530000@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev> <398809.patch.ba5259530000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809#discussion_r2044424476
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lightdm-sway.nix b/nixos/tests/lightdm-sway.nix

Shouldn't there be a test that tests all UWSM not just sway?
