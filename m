From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Mon, 06 Oct 2025 12:39:17 +0000
Message-ID: <418363.rc2406043650@nixpkgs.nixlore.dev>
In-Reply-To: <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2406043650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = with python313Packages; [
> +    cryptography
> +    pycryptodomex
> +    pyyaml
> +    setproctitle
> +    stem
> +  ];
> +  build-system = with python313Packages; [

```suggestion
  build-system = with python3Packages; [
```
