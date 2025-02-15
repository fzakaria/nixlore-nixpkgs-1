From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquerylist: init at 0-unstable-2025-03-03
Date: Sat, 15 Feb 2025 01:32:17 +0000
Message-ID: <382170.rc1956976282@nixpkgs.nixlore.dev>
In-Reply-To: <382170.patch.218abf69722d@nixpkgs.nixlore.dev>
References: <382170@nixpkgs.nixlore.dev> <382170.patch.218abf69722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382170#discussion_r1956976282
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    tabulate
> +  ];
> +
> +  pythonImportsCheck = [ "pyquerylist" ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
