From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.metaflow: init at 2.13.7
Date: Sun, 16 Feb 2025 21:50:23 +0000
Message-ID: <366237.rc1957422409@nixpkgs.nixlore.dev>
In-Reply-To: <366237.patch.d9759cfd78a0@nixpkgs.nixlore.dev>
References: <366237@nixpkgs.nixlore.dev> <366237.patch.d9759cfd78a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366237#discussion_r1957422409
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # Uses tox which tries to install dependencies with pip
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "metaflow" ];
> +
> +  meta = {
> +    description = "Open Source AI/ML Platform";
> +    homepage = "https://metaflow.org/";

```suggestion
    homepage = "https://metaflow.org/";
    changelog = "https://github.com/Netflix/metaflow/releases/tag/${version}"
```
