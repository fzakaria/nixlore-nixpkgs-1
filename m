From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Wed, 10 Dec 2025 16:10:20 +0000
Message-ID: <403310.rc2607294835@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274903938@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274903938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2607294835
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      Enabled = lib.mkOption {
> +        type = types.enum [
> +          0
> +          1
> +        ];
> +        default = 0;
> +        description = "Set to 1 to enable the web server";
> +      };

Do you mean to make easier for the people to set the freeform options or for internal use? If you meant the first one where do you suggest to exposed this helper function?
