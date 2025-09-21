From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-{rebuild; install}: rework logic; use `system.nix`
Date: Sun, 21 Sep 2025 18:47:47 +0000
Message-ID: <389487.c3316187375@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487#issuecomment-3316187375
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos-rebuild is in freeze mode and shouldn't be receiving new features.

Ah, I didn't know about this. Thanks.

> So unless those changes are something that is going to break activation to old version, I would strong recommend this PR being dropped and reworked in nixos-rebuild-ng where all new features should go.

No, it should be ok: this is a breaking change but should only affect how a configuration is evaluated.
