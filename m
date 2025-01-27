From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.compliance-trestle: init at 3.7.0
Date: Mon, 27 Jan 2025 10:44:08 +0000
Message-ID: <377275.rc1930320847@nixpkgs.nixlore.dev>
In-Reply-To: <377275.r2575089232@nixpkgs.nixlore.dev>
References: <377275@nixpkgs.nixlore.dev> <377275.r2575089232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377275#discussion_r1930320847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compliance-trestle/package.nix b/pkgs/development/python-modules/compliance-trestle/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pname = "compliance-trestle";
> +  version = "3.7.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "oscal-compass";
> +    repo = "compliance-trestle";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
