From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Fri, 06 Jun 2025 07:36:52 +0000
Message-ID: <379434.rc2131678979@nixpkgs.nixlore.dev>
In-Reply-To: <379434.rc2131311011@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev> <379434.rc2131311011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#discussion_r2131678979
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pyyaml
> +    ldap3
> +  ];
> +
> +  nativeCheckInputs = [
> +    devpi-server
> +    mock
> +    pytest-cov

done
