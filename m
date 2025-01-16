From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort-cli: init at 2.0.2
Date: Thu, 16 Jan 2025 12:26:31 +0000
Message-ID: <374206.rc1918386113@nixpkgs.nixlore.dev>
In-Reply-To: <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev> <374206.patch.e2f645971d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206#discussion_r1918386113
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-g+6yLvEnZ2Zi7+4M+KDVSL2Qf3COWGgiBtpYrwG4HRM=";
> +  dontNpmBuild = true;
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    npm run test

```suggestion
    runHook preCheck
    npm run test
    runHook postCheck
```
