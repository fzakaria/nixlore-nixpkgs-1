From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sun, 10 Aug 2025 21:55:00 +0000
Message-ID: <393261.rc2265459170@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.2032eb494280@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.2032eb494280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2265459170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoletariat/default.nix b/pkgs/development/python-modules/protoletariat/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "cpcloud";
> +    repo = "protoletariat";
> +    tag = version;
> +    hash = "sha256-oaZmgen/7WkX+nNuphrcyniL7Z/OaeqlcnbCnqR5h0w=";
> +  };
> +
> +  build-system = [
> +    setuptools

```suggestion
```
https://github.com/search?q=repo%3Acpcloud%2Fprotoletariat%20setuptools&type=code
