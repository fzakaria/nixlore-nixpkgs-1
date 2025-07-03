From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-documentai: init at 3.1.0
Date: Thu, 03 Jul 2025 20:05:10 +0000
Message-ID: <376392.rc2183664903@nixpkgs.nixlore.dev>
In-Reply-To: <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
References: <376392@nixpkgs.nixlore.dev> <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376392#discussion_r2183664903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-documentai/default.nix b/pkgs/development/python-modules/google-cloud-documentai/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "Google Cloud DocumentAI API client library";
> +    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-documentai";
> +    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-documentai-v${version}/packages/google-cloud-documentai/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ AdrienLemaire ];
> +  };

meta is missing `platforms` and thus won't be build by hydra.
