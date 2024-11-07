From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Thu, 07 Nov 2024 13:28:18 +0000
Message-ID: <341906.rc1832681383@nixpkgs.nixlore.dev>
In-Reply-To: <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev> <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#discussion_r1832681383
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcipy/default.nix b/pkgs/development/python-modules/hcipy/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Kt2T6EgCrPTJGiygjmFUh1HH1DthFcZ2mMlnlu0HxsE=";
> +  };
> +
> +  build-system = [ setuptools-scm ];

```suggestion
  build-system = [
    setuptools
  	setuptools-scm
  ];
```
