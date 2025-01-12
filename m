From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 12 Jan 2025 13:51:56 +0000
Message-ID: <370444.rc1912456675@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1912456675
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,195 @@
> [...]
> +                      description = "The group name or id that will own the file.";
> +                      default = "root";
> +                    };
> +                    mode = lib.mkOption {
> +                      type = lib.types.strMatching "^[0-7]{3}$";
> +                      description = "The unix file mode of the file. Must be a 3-digit octal number.";
> +                      default = "400";
> +                    };

These are currently not used by the on machine generator. Please ignore if that is still in the works :)
