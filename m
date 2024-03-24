From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bcachefs: support unlock with clevis in systemd stage 1
Date: Sun, 24 Mar 2024 19:24:24 +0000
Message-ID: <295736.r1956634335@nixpkgs.nixlore.dev>
In-Reply-To: <295736@nixpkgs.nixlore.dev>
References: <295736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295736#pullrequestreview-1956634335
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me, though I haven't tested it in any way. Maybe we should add the `clevisBcachefs` test to `nixos/tests/installer-systemd-stage-1.nix`?
