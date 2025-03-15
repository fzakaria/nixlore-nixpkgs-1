From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquerylist: init at 0-unstable-2025-03-03
Date: Sat, 15 Mar 2025 17:04:57 +0000
Message-ID: <382170.rc1997065408@nixpkgs.nixlore.dev>
In-Reply-To: <382170.patch.218abf69722d@nixpkgs.nixlore.dev>
References: <382170@nixpkgs.nixlore.dev> <382170.patch.218abf69722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382170#discussion_r1997065408
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "markmuetz";
> +    repo = "pyquerylist";
> +    rev = "1de783a7eddbe0726c6bf49c90153f1130c18ef8";
> +    hash = "sha256-ZhXFnzCKhcFPH8ayxwnDucD6v4E1y0jIk+3SeARAHlw=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
