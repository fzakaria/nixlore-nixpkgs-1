From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 13:24:08 +0000
Message-ID: <353033.rc1826568698@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.db8c8b5413f3@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.db8c8b5413f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826568698
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-T7fXlRdFtcVw5WURPqZhCmulUi1ZnCfCXgcLtTHeNas=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
