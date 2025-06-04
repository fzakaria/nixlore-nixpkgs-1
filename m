From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpm: init at 2.15.0
Date: Wed, 04 Jun 2025 07:28:40 +0000
Message-ID: <413778.rc2125884207@nixpkgs.nixlore.dev>
In-Reply-To: <413778.patch.06fc7294df6c@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev> <413778.patch.06fc7294df6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778#discussion_r2125884207
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpm/package.nix b/pkgs/by-name/mc/mcpm/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +pythonWithPackages.pkgs.buildPythonApplication {
> +  pname = "mcpm";
> +  version = "1.13.1"; # From src/mcpm/version.py
> +
> +  src = fetchFromGitHub {
> +    owner = "pathintegral-institute";
> +    repo = "mcpm.sh";
> +    rev = "v1.13.1";

```suggestion
    tag = "v${version}";
```
