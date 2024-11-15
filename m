From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 12:42:01 +0000
Message-ID: <352776.rc1843705746@nixpkgs.nixlore.dev>
In-Reply-To: <352776.patch.e625038c73cb@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.patch.e625038c73cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1843705746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardano-tools/default.nix b/pkgs/development/python-modules/cardano-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pname = "cardano_tools";
> +    inherit version;
> +    hash = "sha256-RFyKXHafV+XgRJSsTjASCCw9DxvZqertf4NNN616Bp4=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
