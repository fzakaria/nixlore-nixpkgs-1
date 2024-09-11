From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 11 Sep 2024 08:24:16 +0000
Message-ID: <333545.c2342983476@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#issuecomment-2342983476
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We managed to package third-party apps in https://github.com/NixOS/nixpkgs/pull/328634

So you can add your derivation into `pkgs/servers/nextcloud/packages/thirdparty.nix`
