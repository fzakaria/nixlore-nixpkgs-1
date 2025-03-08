From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.backtesting: init at 0.6.3
Date: Sat, 08 Mar 2025 18:22:05 +0000
Message-ID: <388260.rc1986129206@nixpkgs.nixlore.dev>
In-Reply-To: <388260.patch.a3f57452168c@nixpkgs.nixlore.dev>
References: <388260@nixpkgs.nixlore.dev> <388260.patch.a3f57452168c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388260#discussion_r1986129206
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-GIhSObfsz8Zywcj4YcrBeb7l7c0m2PQJZJRyrb0IMbU=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
