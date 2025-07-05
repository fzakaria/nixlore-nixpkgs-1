From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.fastdotcom: init at 0.0.6
Date: Sat, 05 Jul 2025 23:06:25 +0000
Message-ID: <422613.rc2187819516@nixpkgs.nixlore.dev>
In-Reply-To: <422613.patch.fa58891bba22@nixpkgs.nixlore.dev>
References: <422613@nixpkgs.nixlore.dev> <422613.patch.fa58891bba22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422613#discussion_r2187819516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdotcom/default.nix b/pkgs/development/python-modules/fastdotcom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "fastdotcom";
> +    inherit version;
> +    hash = "sha256-DAj5Bp8Vlg/NQSnz0yF/nHlIO7kStHlBABwvTWHVsIo=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

We use more Python lingo these days.
