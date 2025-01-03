From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Fri, 03 Jan 2025 02:14:12 +0000
Message-ID: <363371.rc1901420766@nixpkgs.nixlore.dev>
In-Reply-To: <363371.patch.46188b82175b@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev> <363371.patch.46188b82175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1901420766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bk7231tools/default.nix b/pkgs/development/python-modules/bk7231tools/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "bk7231tools";
> +  version = "2.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tuya-cloudcutter";
> +    repo = "bk7231tools";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
