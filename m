From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Fri, 11 Apr 2025 14:48:12 +0000
Message-ID: <397946.rc2039701767@nixpkgs.nixlore.dev>
In-Reply-To: <397946.patch.cddab19521e2@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev> <397946.patch.cddab19521e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#discussion_r2039701767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix b/pkgs/development/python-modules/onelogin-aws-assume-role/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "onelogin-aws-assume-role";
> +  version = "v1.10.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "onelogin";
> +    repo = "onelogin-python-aws-assume-role";
> +    rev = version;

```suggestion
  version = "1.10.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "onelogin";
    repo = "onelogin-python-aws-assume-role";
    tag = "v${version}";
```
