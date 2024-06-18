From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Tue, 18 Jun 2024 14:17:35 +0000
Message-ID: <320554.rc1644550072@nixpkgs.nixlore.dev>
In-Reply-To: <320554.patch.16fc7e414655@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.patch.16fc7e414655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1644550072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-gsvDBoT1xnO/V4YyannIF4Md+fIcsM5mXu6295ZVATo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    setuptools-scm
> +    wheel

```suggestion
```
