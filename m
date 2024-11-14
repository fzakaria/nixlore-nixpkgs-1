From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Thu, 14 Nov 2024 15:42:37 +0000
Message-ID: <355835.rc1842446882@nixpkgs.nixlore.dev>
In-Reply-To: <355835.r2436449337@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.r2436449337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1842446882
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/froide.nix b/nixos/tests/froide.nix
> @@ -0,0 +1,90 @@
> +import ./make-test-python.nix ({ lib, ... }: {
> +  name = "paperless";

This is still paperless
