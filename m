From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.git: 2.94.0-pre-20250516_a7634f87aac5 -> 2.94.0-pre-20250530_3815dd5e64fc
Date: Sat, 14 Jun 2025 11:30:41 +0000
Message-ID: <412637.c2972636523@nixpkgs.nixlore.dev>
In-Reply-To: <412637@nixpkgs.nixlore.dev>
References: <412637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412637#issuecomment-2972636523
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installer tests currently fail on all Lix because somehow the installed system depends on a `nixos-rebuild-ng` without overridden `nix`.
