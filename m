From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ryd-client: init at 0.0.6
Date: Fri, 28 Jun 2024 09:14:43 +0000
Message-ID: <322094.rc1658403367@nixpkgs.nixlore.dev>
In-Reply-To: <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
References: <322094@nixpkgs.nixlore.dev> <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322094#discussion_r1658403367
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ryd-client/default.nix b/pkgs/development/python-modules/ryd-client/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-PxrVdVw+dAkF8WWzYyg2/B5CFurNPA5XRNtH9uu/SiY=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ requests ];
> +}

```suggestion
  meta = {
    description = "Client library for the Return YouTube Dislike API";
    homepage = "https://github.com/bbilly1/ryd-client";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
  };
}
```
please add `meta` part
