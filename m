From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepsearch-glm: init at 1.0.0
Date: Sat, 18 Jan 2025 01:41:07 +0000
Message-ID: <374670.rc1920924634@nixpkgs.nixlore.dev>
In-Reply-To: <374670.patch.55400f8d3c63@nixpkgs.nixlore.dev>
References: <374670@nixpkgs.nixlore.dev> <374670.patch.55400f8d3c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374670#discussion_r1920924634
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepsearch-glm/default.nix b/pkgs/development/python-modules/deepsearch-glm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  # only check that import works here
> +  pythonImportsCheck = [
> +    "deepsearch_glm"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/DS4SD/deepsearch-glm/releases/tag/v${version}";
> +    description = "Create fast graph language models from converted PDF documents for knowledge extraction and Q&A.";

get rid of the period at the end
