From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Wed, 14 Aug 2024 05:30:42 +0000
Message-ID: <334452.rc1716329995@nixpkgs.nixlore.dev>
In-Reply-To: <334452@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#discussion_r1716329995
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oschmod/default.nix b/pkgs/development/python-modules/oschmod/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-vsmSFvMWFe5lOypch8rPtOS2GEwOn3HaGGMA2srpdPM=";
> +  };
> +  build-system = [ setuptools ];
> +
> +  meta = {
> +    description = "oschmod is a Python package to change file permissions on Windows, macOS, and Linux";

```suggestion
    description = "Change file permissions on Windows, macOS, and Linux";
```
