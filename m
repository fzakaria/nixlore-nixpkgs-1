From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Wed, 14 May 2025 07:12:39 +0000
Message-ID: <363017.rc2088218730@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.1bcc306ac0d3@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.1bcc306ac0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r2088218730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ip2location/default.nix b/pkgs/development/python-modules/ip2location/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "chrislim2888";
> +    repo = "ip2location-python";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-KQScfP+1xLx+c7dC+S0bodx6qV/86gQQGlLOc0Bn8jo=";
> +  };
> +
> +  pythonImportsCheck = [ "IP2Location" ];
> +

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
