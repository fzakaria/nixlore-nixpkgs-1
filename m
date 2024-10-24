From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pepit: init at 0.3.2
Date: Thu, 24 Oct 2024 06:14:50 +0000
Message-ID: <295637.rc1814326763@nixpkgs.nixlore.dev>
In-Reply-To: <295637.patch.d570509c20df@nixpkgs.nixlore.dev>
References: <295637@nixpkgs.nixlore.dev> <295637.patch.d570509c20df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295637#discussion_r1814326763
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pepit/default.nix b/pkgs/development/python-modules/pepit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PerformanceEstimation";
> +    repo = "PEPit";
> +    rev = version;
> +    hash = "sha256-Gdymdfi0Iv9KXBNSbAEWGYIQ4k5EONnbyWs+99L5D/A=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  buildSystem = [ setuptools ];
```
