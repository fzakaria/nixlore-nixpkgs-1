From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytest-alembic: init at 0.11.1
Date: Sun, 08 Sep 2024 20:20:10 +0000
Message-ID: <340339.rc1749347679@nixpkgs.nixlore.dev>
In-Reply-To: <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev> <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339#discussion_r1749347679
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations.";
> +    homepage = "https://github.com/schireson/pytest-alembic";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rcoeurjoly ];
> +  };

```suggestion
  meta = {
    description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations.";
    homepage = "https://github.com/schireson/pytest-alembic";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ rcoeurjoly ];
  };
```
As suggested in https://github.com/NixOS/nixpkgs/issues/208242
