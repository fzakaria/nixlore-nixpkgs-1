From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.10.0
Date: Sun, 20 Apr 2025 02:13:12 +0000
Message-ID: <399843.rc2051617176@nixpkgs.nixlore.dev>
In-Reply-To: <399843.r2780128240@nixpkgs.nixlore.dev>
References: <399843@nixpkgs.nixlore.dev> <399843.r2780128240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399843#discussion_r2051617176
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  runScript = "/opt/defold/Defold";
> +
> +  targetPkgs = pkgs: runtimeLibs;
> +
> +  profile = ''
> +    export JAVA_TOOL_OPTIONS="--add-opens=java.base/sun.nio.fs=ALL-UNNAMED --add-opens=java.desktop/sun.awt.image=ALL-UNNAMED"
> +  '';

might should use `env` here? not sure.
