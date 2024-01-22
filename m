From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nameko: init at 2.4.1
Date: Mon, 22 Jan 2024 10:06:49 +0000
Message-ID: <282841.rc1461618117@nixpkgs.nixlore.dev>
In-Reply-To: <282841.patch.7c95720fd6c7@nixpkgs.nixlore.dev>
References: <282841@nixpkgs.nixlore.dev> <282841.patch.7c95720fd6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282841#discussion_r1461618117
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nameko/default.nix b/pkgs/development/python-modules/nameko/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "nameko"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A microservices framework for Python that lets service developers concentrate on application logic and encourages testability.";

```suggestion
    description = "A microservices framework that lets service developers concentrate on application logic and encourages testability";
```

No period at the end please. The rest is opinionated.
