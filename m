From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 08:45:27 +0000
Message-ID: <283768.rc1467364694@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467364694
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix

There's quite few services enabled together with the netmaker server. Aren't these going to clash with services that user would have configured in their configuration ?
