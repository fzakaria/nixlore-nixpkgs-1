From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ryd-client: init at 0.0.6
Date: Tue, 02 Jul 2024 16:57:49 +0000
Message-ID: <322094.rc1662876549@nixpkgs.nixlore.dev>
In-Reply-To: <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
References: <322094@nixpkgs.nixlore.dev> <322094.patch.a0eaad753169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322094#discussion_r1662876549
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ryd-client/default.nix b/pkgs/development/python-modules/ryd-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-PxrVdVw+dAkF8WWzYyg2/B5CFurNPA5XRNtH9uu/SiY=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ requests ];
> +
> +  meta = {
> +    description = "Python client library for the Return YouTube Dislike API ";

```suggestion
    description = "Python client library for the Return YouTube Dislike API";
```
