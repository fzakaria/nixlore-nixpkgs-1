From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Sun, 07 Jul 2024 12:45:23 +0000
Message-ID: <324894.rc1667686654@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1667686654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/flaresolverr.nix b/nixos/tests/flaresolverr.nix
> @@ -0,0 +1,19 @@
> +import ./make-test-python.nix (

is there any more we can do here that would provide value?
