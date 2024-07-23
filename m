From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-gvm: init at 22.6.5
Date: Tue, 23 Jul 2024 20:57:29 +0000
Message-ID: <329501.rc1688707416@nixpkgs.nixlore.dev>
In-Reply-To: <329501.patch.b420f2341f82@nixpkgs.nixlore.dev>
References: <329501@nixpkgs.nixlore.dev> <329501.patch.b420f2341f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329501#discussion_r1688707416
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg-gvm/package.nix b/pkgs/by-name/pg/pg-gvm/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "greenbone";
> +    repo = "pg-gvm";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-19ZmQdLjfwJwOMoO16rKJYKOnRyt7SQOdkYTxt8WQ2A=";
> +  };
> +
> +  configurePhase = ''

```suggestion
  configurePhase = ''
```

hooks are missing
