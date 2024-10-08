From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Rename macos-builder.nix -> nix-builder-vm.nix
Date: Tue, 08 Oct 2024 11:49:02 +0000
Message-ID: <347255.rc1791727385@nixpkgs.nixlore.dev>
In-Reply-To: <347255.rc1791668226@nixpkgs.nixlore.dev>
References: <347255@nixpkgs.nixlore.dev> <347255.rc1791668226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347255#discussion_r1791727385
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
> @@ -0,0 +1,284 @@
> [...]
> +      openssh = {
> +        enable = true;
> +
> +        authorizedKeysFiles = [ "${keysDirectory}/%u_${keyType}.pub" ];
> +      };
> +    };
> +
> +    system.build.macos-builder-installer =

Could still be done in a separate commit in this PR that keeps the first commit as the specific rename commit
