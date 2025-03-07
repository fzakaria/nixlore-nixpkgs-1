From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Fri, 07 Mar 2025 23:57:44 +0000
Message-ID: <384397.rc1985857989@nixpkgs.nixlore.dev>
In-Reply-To: <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1985857989
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/package.nix b/pkgs/by-name/gr/graphql-language-service-cli/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  passthru = {
> +    updateScript = gitUpdater {
> +      rev-prefix = "graphql-language-service-cli@";
> +    };
> +
> +    tests.version = testers.testVersion {
> +      package = graphql-language-service-cli;
> +    };

remove add add versionCheckHook to nativeCheckInputs
