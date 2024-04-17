From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trak: init at 0.0.5
Date: Wed, 17 Apr 2024 23:32:14 +0000
Message-ID: <304910.rc1569669291@nixpkgs.nixlore.dev>
In-Reply-To: <304910.patch.18c0dc279259@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev> <304910.patch.18c0dc279259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910#discussion_r1569669291
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    typer
> +  ] ++ typer.optional-dependencies.all;
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  meta = with lib; {
> +    description = "Keep a record of the time you dedicate to your projects.";

```suggestion
    description = "Keep a record of the time you dedicate to your projects";
```
