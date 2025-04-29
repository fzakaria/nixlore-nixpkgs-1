From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 29 Apr 2025 09:48:19 +0000
Message-ID: <262427.rc2065953553@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2063277596@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2063277596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2065953553
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,549 @@
> [...]
> +                  type = str;
> +                  default = "homebridge";
> +                  description = "Name of the systemd service to log to";
> +                  readOnly = true;
> +                };
> +              };
> +            };
> +          };

Great!
