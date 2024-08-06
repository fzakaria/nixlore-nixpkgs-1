From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlalchemy-json: init at 0.7.0
Date: Tue, 06 Aug 2024 14:32:57 +0000
Message-ID: <268117.rc1705651813@nixpkgs.nixlore.dev>
In-Reply-To: <268117.patch.f35cbb2896e5@nixpkgs.nixlore.dev>
References: <268117@nixpkgs.nixlore.dev> <268117.patch.f35cbb2896e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268117#discussion_r1705651813
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-json/default.nix b/pkgs/development/python-modules/sqlalchemy-json/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "edelooff";
> +    repo = "sqlalchemy-json";
> +    rev = "v${version}";
> +    hash = "sha256-Is3DznojvpWYFSDutzCxRLceQMIiS3ZIg0c//MIOF+s=";
> +  };
> +
> +  propagatedBuildInputs = [ sqlalchemy ];

```suggestion
  dependencies = [ sqlalchemy ];
```
