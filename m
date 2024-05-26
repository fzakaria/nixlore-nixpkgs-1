From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: add run-on-nixos-artwork test
Date: Sun, 26 May 2024 00:15:54 +0000
Message-ID: <314690.rc1614968496@nixpkgs.nixlore.dev>
In-Reply-To: <314690@nixpkgs.nixlore.dev>
References: <314690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314690#discussion_r1614968496
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/tests/run-on-nixos-artwork.nix b/pkgs/tools/graphics/sanjuuni/tests/run-on-nixos-artwork.nix
> @@ -0,0 +1,38 @@
> +{

`runCommand` is more appropriate here.
