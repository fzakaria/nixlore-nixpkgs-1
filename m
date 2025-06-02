From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 08:45:36 +0000
Message-ID: <412668.rc2120462239@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2119361029@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2119361029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120462239
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,149 @@
> [...]
> +        HOST = "0.0.0.0";
> +        CONSOLE_JSON_STRING_LENGTH = 255;
> +      };
> +      default = { };
> +      description = "Environment variables that will be set for the service. See https://www.librechat.ai/docs/configuration/dotenv for a full list.";
> +    };
> +    settings = lib.mkOption {
> +      type = lib.types.attrs;

Thanks for the heads up! I've amended all the attr options to use submodules instead.
