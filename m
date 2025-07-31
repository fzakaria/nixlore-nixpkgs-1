From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Thu, 31 Jul 2025 20:12:25 +0000
Message-ID: <417221.rc2246287922@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.b68d6303c1f9@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.b68d6303c1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2246287922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix

That commit should probably be combined with the update as otherwise the update breaks the module.
