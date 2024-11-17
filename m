From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-benchmark: init at 1.7.1
Date: Sun, 17 Nov 2024 15:52:30 +0000
Message-ID: <326521.rc1845495107@nixpkgs.nixlore.dev>
In-Reply-To: <326521.patch.c037e6136cbb@nixpkgs.nixlore.dev>
References: <326521@nixpkgs.nixlore.dev> <326521.patch.c037e6136cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326521#discussion_r1845495107
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-quotes/default.nix b/pkgs/development/python-modules/pylint-quotes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-LWuz+ooaha86+KDKh1pxmsW823NcRXVihGmdgJwQnJU=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
And `dependencies` for runtime dependencies.
