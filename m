From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 14:37:51 +0000
Message-ID: <337434.rc1731350374@nixpkgs.nixlore.dev>
In-Reply-To: <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.patch.56ec187b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1731350374
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    repo = "pystac-client";
> +    rev = "v${version}";
> +    hash = "sha256-tzfpvNtj+KkKjA75En+OwxYQWGzxHLACLkzWT2j/ThU=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
