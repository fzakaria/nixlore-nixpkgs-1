From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 13:43:47 +0000
Message-ID: <359718.rc1869530537@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869530537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    # Note: There are no tagged releases yet so we just use the latest revision
> +    rev = "03f77f0"; # "refs/tags/${version}";
> +    hash = "sha256-sxb6nBVoTTOAOs11uwDbtgH9cJ7yc7gwqxhoftgdVMU=";
> +  };
> +
> +  dependencies = [
> +    pydantic
> +    pytest

```suggestion
```
`pytest` is a check dependency.
