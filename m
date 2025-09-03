From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:02:17 +0000
Message-ID: <405028.rc2318912236@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318912236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoctopuce/default.nix b/pkgs/development/python-modules/yoctopuce/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-6NMjHWBmTd3ZatSV7kOMK4A034pFFio/FZbEg4+Lyhs=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
