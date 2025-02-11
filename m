From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Tue, 11 Feb 2025 06:32:05 +0000
Message-ID: <380873.rc1950292604@nixpkgs.nixlore.dev>
In-Reply-To: <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1950292604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  # missing metaflow_test
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Open Source AI/ML Platform";
> +    homepage = "https://metaflow.org/";
> +    changelog = "https://github.com/Netflix/metaflow/compare/2.13.8...2.13.9";

This doesn't make sense.
```suggestion
    changelog = "https://github.com/Netflix/metaflow/releases/tag/${src.tag}";
