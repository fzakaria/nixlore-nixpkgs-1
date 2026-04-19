From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Sun, 19 Apr 2026 19:47:30 +0000
Message-ID: <296740.rc3107404732@nixpkgs.nixlore.dev>
In-Reply-To: <296740.patch.d7303d322df9@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev> <296740.patch.d7303d322df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#discussion_r3107404732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netket/default.nix b/pkgs/development/python-modules/netket/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  doCheck = false; # tests use up my ram, and they fail anyway
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-xdist
> +    pytest-cov
> +    pytest-json-report
> +    coverage

```suggestion
```
