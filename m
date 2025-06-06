From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Fri, 06 Jun 2025 01:51:29 +0000
Message-ID: <379434.rc2131311011@nixpkgs.nixlore.dev>
In-Reply-To: <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev> <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#discussion_r2131311011
X-GitHub-Login: mweinelt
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

```suggestion
    pytest-cov-stub
```

Let's use the stub, we don't actually need coverage testing.
