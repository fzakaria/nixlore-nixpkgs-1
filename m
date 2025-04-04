From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin jellyfin-apiclient-python to version 1.10.0
Date: Fri, 04 Apr 2025 16:18:20 +0000
Message-ID: <396064.rc2029103973@nixpkgs.nixlore.dev>
In-Reply-To: <396064.patch.40bd63a475c3@nixpkgs.nixlore.dev>
References: <396064@nixpkgs.nixlore.dev> <396064.patch.40bd63a475c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396064#discussion_r2029103973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -363,6 +363,18 @@ let
>          };
>        });
>  
> +      # Pinned due to home-assistant still needing 1.10.0 verison
> +      # Remove this when home-assistant upates the jellyfin-apiclient-python version
> +      jellyfin-apiclient-python = super.jellyfin-apiclient-python.overridePythonAttrs (oldAttrs: rec {

Please put this in approximate alphabetical order.
