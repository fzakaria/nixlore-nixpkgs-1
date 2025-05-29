From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 29 May 2025 19:03:55 +0000
Message-ID: <262427.rc2114574034@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2114574034
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-Ofj1QzDIeu4hjuonOlAHqrFDeU81gCEbMQaymyae8Pk=";
> +  };
> +in
> +buildNpmPackage {
> +  pname = "homebridge";
> +  inherit version src;
> +
> +  nodejs = nodejs_22;

AFAIK nodejs is nodejs_22, so no need for this
