From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 07:56:48 +0000
Message-ID: <382630.rc1959232671@nixpkgs.nixlore.dev>
In-Reply-To: <382630.rc1958697031@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.rc1958697031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1959232671
X-GitHub-Login: stigtsp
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

Thats fine with me. It makes sense to add yourself to `maintainers` in this PR (in a separate commit).
