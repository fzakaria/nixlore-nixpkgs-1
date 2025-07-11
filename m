From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.8
Date: Fri, 11 Jul 2025 09:07:00 +0000
Message-ID: <422258.rc2200147055@nixpkgs.nixlore.dev>
In-Reply-To: <422258.patch.7dc6f0653ce2@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev> <422258.patch.7dc6f0653ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258#discussion_r2200147055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  preCheck = ''
> +    export DJANGO_SETTINGS_MODULE=project.settings
> +  '';
> +
> +  pythonImportsCheck = [ "dynaconf" ];
> +
> +  doInstallCheck = true;
> +

This can be omitted.
