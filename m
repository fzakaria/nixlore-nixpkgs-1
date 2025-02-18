From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 17:58:40 +0000
Message-ID: <382630.rc1960249619@nixpkgs.nixlore.dev>
In-Reply-To: <382630.rc1958697031@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.rc1958697031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1960249619
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/age-plugin-tpm-decrypt.nix b/nixos/tests/age-plugin-tpm-decrypt.nix
> @@ -0,0 +1,33 @@
> +import ./make-test-python.nix (
> +  { pkgs, ... }:
> +  {
> +    name = "age-plugin-tpm-decrypt";
> +    meta = with pkgs.lib.maintainers; {
> +      maintainers = [ sgo ];

Awesome! I'd be honored
