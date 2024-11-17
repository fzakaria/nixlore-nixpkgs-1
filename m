From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agorakit: init at 1.9.2
Date: Sun, 17 Nov 2024 15:08:34 +0000
Message-ID: <345014.rc1845486543@nixpkgs.nixlore.dev>
In-Reply-To: <345014.rc1826131608@nixpkgs.nixlore.dev>
References: <345014@nixpkgs.nixlore.dev> <345014.rc1826131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345014#discussion_r1845486543
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
> @@ -0,0 +1,482 @@
> [...]
> +        default = null;
> +        description = "SMTP encryption mechanism to use.";
> +      };
> +    };
> +
> +    maxUploadSize = mkOption {
> +      type = types.str;
> +      default = "18M";

There's no default upstream, this is a generic PHP setting
