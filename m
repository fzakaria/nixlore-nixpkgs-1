From: "Jamalam360" <Jamalam360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Sun, 22 Sep 2024 07:28:09 +0000
Message-ID: <340558.rc1769972074@nixpkgs.nixlore.dev>
In-Reply-To: <340558.rc1769672387@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev> <340558.rc1769672387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#discussion_r1769972074
X-GitHub-Login: Jamalam360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,253 @@
> [...]
> +            example = "\${WORKING_DIRECTORY}/keystore.jks";
> +          };
> +
> +          keyPassword = mkOption {
> +            description = "Key password to use";
> +            default = "";
> +            type = types.str;
> +          };

What's the best way to go about fixing this, since the program just reads it in plaintext from the config file?
