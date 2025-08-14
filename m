From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 14 Aug 2025 10:36:46 +0000
Message-ID: <387274.rc2276249864@nixpkgs.nixlore.dev>
In-Reply-To: <387274.rc2025809119@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.rc2025809119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2276249864
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,443 @@
> [...]
> +                    '';
> +                  };
> +                  binds = mkOption {
> +                    type = types.listOf (
> +                      types.submodule {
> +                        freeformType = format.type;
> +                        options = {
> +                          host = mkOption {

Options are now nullable.
