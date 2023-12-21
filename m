From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Thu, 21 Dec 2023 10:52:19 +0000
Message-ID: <272997.rc1433908521@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1433908521
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    # This is the python module imported by dnf4 when plugins are loaded.
> +    "dnfpluginscore"
> +  ];
> +
> +  # Don's use symbolic links so argv[0] is set to the correct value.

```suggestion
  # Don't use symbolic links so argv[0] is set to the correct value.
```
