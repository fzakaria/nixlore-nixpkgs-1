From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:24:25 +0000
Message-ID: <331750.rc1811557645@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.bda93d1d8265@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.bda93d1d8265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811557645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-htmx/default.nix b/pkgs/development/python-modules/django-htmx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pythonImportsCheck = [ "django_htmx" ];
> +
> +  meta = {
> +    description = "Extensions for using Django with htmx";
> +    homepage = "https://github.com/adamchainz/django-htmx";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

same here
