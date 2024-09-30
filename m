From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Mon, 30 Sep 2024 15:27:24 +0000
Message-ID: <344225.rc1781346275@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1779906820@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1779906820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1781346275
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    keywords = [
> +      "Database"
> +      "SQL"
> +    ];
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

They can be. It will be helpful if people override it. finalAttrs is always better than `rec` and `let...in`.
