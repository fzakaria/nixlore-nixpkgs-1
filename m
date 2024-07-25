From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-alerts: init at 0.6.0
Date: Thu, 25 Jul 2024 04:31:55 +0000
Message-ID: <329812.rc1690782951@nixpkgs.nixlore.dev>
In-Reply-To: <329812@nixpkgs.nixlore.dev>
References: <329812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329812#discussion_r1690782951
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9678,6 +9678,10 @@ with pkgs;
>  
>    md2gemini = with python3.pkgs; toPythonApplication md2gemini;
>  
> +  mdbook-alerts = callPackage ../tools/text/mdbook-alerts {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +  };

this can be removed entirely once by-name is used
