From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Thu, 13 Feb 2025 04:36:29 +0000
Message-ID: <380873.rc1953792032@nixpkgs.nixlore.dev>
In-Reply-To: <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1953792032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  dependencies = [
> +    boto3
> +    requests
> +  ];
> +
> +  nativeCheckInputs = [
> +    requests
> +  ];

```suggestion
```
requests is already in `dependencies`
