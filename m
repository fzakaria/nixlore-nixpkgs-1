From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 10:32:03 +0000
Message-ID: <264331.rc1379899936@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1379598081@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1379598081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379899936
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +        description = ''
> +          Port of the substitute server to listen to.
> +        '';
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "nobody";

Updated to use `guix-publish` user instead.
