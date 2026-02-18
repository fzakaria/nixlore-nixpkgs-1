From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Wed, 18 Feb 2026 17:52:18 +0000
Message-ID: <388414.c3922286132@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-3922286132
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my first PR for NixOS. I have since realized the following: the aim of systemd service hardening is to do what we can without breaking the many ways a service can be configured (even though configuring an entire service via environmentFile isn't really 'the Nix way'). I think I was overthinking it; this should be handled on a per-configuration basis (I now use nftables with per-service systemd rules).
