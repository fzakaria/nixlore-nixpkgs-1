From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 12:47:33 +0000
Message-ID: <400088.rc2063584960@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.1927f4bc63aa@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.1927f4bc63aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063584960
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  joblib,
> +  matplotlib,
> +  numpy,
> +  scikit-learn,
> +  scipy,
> +  pytestCheckHook,
> +  pythonAtLeast,
> +  pythonOlder,

Can you please clean all the parameters that are unused? Here and in the other files too.
