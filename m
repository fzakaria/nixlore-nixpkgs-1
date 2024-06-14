From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 4.0.1 -> 4.1.0
Date: Fri, 14 Jun 2024 22:14:30 +0000
Message-ID: <319650.rc1640396743@nixpkgs.nixlore.dev>
In-Reply-To: <319650.patch.f5ad08a4d032@nixpkgs.nixlore.dev>
References: <319650@nixpkgs.nixlore.dev> <319650.patch.f5ad08a4d032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319650#discussion_r1640396743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
> @@ -8,6 +8,7 @@
>    configobj,
>    prompt-toolkit,
>    psycopg,
> +  python3,

We cannot use python3 in python-modules as that would mix python versions and break overlays.
