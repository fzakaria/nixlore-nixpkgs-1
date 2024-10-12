From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atticd: init module
Date: Sat, 12 Oct 2024 21:26:56 +0000
Message-ID: <347749.rc1797779168@nixpkgs.nixlore.dev>
In-Reply-To: <347749.patch.8d4f3f2b3e9e@nixpkgs.nixlore.dev>
References: <347749@nixpkgs.nixlore.dev> <347749.patch.8d4f3f2b3e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347749#discussion_r1797779168
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/atticd.nix b/nixos/modules/services/networking/atticd.nix
> @@ -0,0 +1,241 @@
> [...]
> +        ];
> +        default = "monolithic";
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf (cfg.enable) (
> +    lib.mkMerge [

i dont really see with what we are merging here, is that actually needed?
