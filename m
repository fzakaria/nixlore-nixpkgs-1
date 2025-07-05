From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-pghistory: init at 3.7.0
Date: Sat, 05 Jul 2025 09:09:36 +0000
Message-ID: <421616.rc2186996776@nixpkgs.nixlore.dev>
In-Reply-To: <421616.patch.5ea515a7eb13@nixpkgs.nixlore.dev>
References: <421616@nixpkgs.nixlore.dev> <421616.patch.5ea515a7eb13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421616#discussion_r2186996776
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pghistory/default.nix b/pkgs/development/python-modules/django-pghistory/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    django-pgtrigger
> +  ];
> +
> +  pythonImportsCheck = [ "pghistory" ];
> +
> +  meta = {
> +    changelog = "https://github.com/Opus10/django-pghistory/releases/tag/${version}";
> +    description = "History tracking for Django and Postgres.";

```suggestion
    description = "History tracking for Django and Postgres";
```
