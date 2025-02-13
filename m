From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Thu, 13 Feb 2025 14:33:24 +0000
Message-ID: <381032.c2656781223@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-2656781223
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix store is mounted read-only at a lower level so this change shouldn't affect what wrapped applications are able to do, I think. But I would be happy to add a per-derivation flag.
