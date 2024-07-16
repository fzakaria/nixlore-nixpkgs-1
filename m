From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic-exporter: init at 0.2.5
Date: Tue, 16 Jul 2024 09:17:17 +0000
Message-ID: <290452.rc1679048472@nixpkgs.nixlore.dev>
In-Reply-To: <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
References: <290452@nixpkgs.nixlore.dev> <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290452#discussion_r1679048472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  python3Packages,
> +  borgmatic,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "prometheus-borgmatic-exporter";
> +  version = "0.2.5";
> +
> +  format = "pyproject";

```suggestion
    pyproject = true;
```
