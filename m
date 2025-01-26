From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Sun, 26 Jan 2025 20:34:47 +0000
Message-ID: <376386.rc1929867287@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1929867287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +
> +    aioresponses
> +    pytest-asyncio
> +    pytest-cov
> +    pytest-mock

```suggestion
    aioresponses
    pytestCheckHook
    pytest-asyncio
    pytest-cov-mock
    pytest-mock
```
