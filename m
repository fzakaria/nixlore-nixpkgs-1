From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{everett,comet-ml,cometx}: init at {3.4.0,3.49.11,2.3.1}
Date: Tue, 16 Sep 2025 20:55:56 +0000
Message-ID: <419869.rc2353634886@nixpkgs.nixlore.dev>
In-Reply-To: <419869.patch.30068508fd4f@nixpkgs.nixlore.dev>
References: <419869@nixpkgs.nixlore.dev> <419869.patch.30068508fd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419869#discussion_r2353634886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  urllib3,
> +  wrapt,
> +  wurlitzer,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "comet-ml";
> +  version = "3.49.11";

```suggestion
  version = "3.49.11";
  pyproject = true;
```
and also add build-system
