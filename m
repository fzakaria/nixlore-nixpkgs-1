From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:40:34 +0000
Message-ID: <376176.rc1995799977@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995799977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-jKFJ6k7/oRSp1DVAeNAlLbxT4pHNzGPyPjS4+2W6FfM=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

We prefer the PEP517 lingo here.
