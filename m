From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 21:52:29 +0000
Message-ID: <265783.rc1398276429@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061296@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398276429
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +        };
> +      };
> +
> +      services.bitwarden_directory_connector = {
> +        description = "Main process for Bitwarden Directory Connector";
> +        wantedBy = ["multi-user.target"];
> +        after = ["network-online.target"];
> +        wants = [];

Upstream unit?
