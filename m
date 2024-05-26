From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: add run-on-nixos-artwork test
Date: Sun, 26 May 2024 02:48:07 +0000
Message-ID: <314690.rc1615006888@nixpkgs.nixlore.dev>
In-Reply-To: <314690.rc1614968496@nixpkgs.nixlore.dev>
References: <314690@nixpkgs.nixlore.dev> <314690.rc1614968496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314690#discussion_r1615006888
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/tests/run-on-nixos-artwork.nix b/pkgs/tools/graphics/sanjuuni/tests/run-on-nixos-artwork.nix
> @@ -0,0 +1,38 @@
> +{

Definitely. I've modified the test to use `runCommand`.
