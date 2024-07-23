From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-gvm: init at 22.6.5
Date: Tue, 23 Jul 2024 21:13:25 +0000
Message-ID: <329501.rc1688736408@nixpkgs.nixlore.dev>
In-Reply-To: <329501.patch.b420f2341f82@nixpkgs.nixlore.dev>
References: <329501@nixpkgs.nixlore.dev> <329501.patch.b420f2341f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329501#discussion_r1688736408
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg-gvm/package.nix b/pkgs/by-name/pg/pg-gvm/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-19ZmQdLjfwJwOMoO16rKJYKOnRyt7SQOdkYTxt8WQ2A=";
> +  };
> +
> +  strictDeps = true;
> +
> +  configurePhase = ''
> +  runHook preConfigure

```suggestion
    runHook preConfigure
```
