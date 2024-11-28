From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 03:17:32 +0000
Message-ID: <359718.rc1861457729@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861457729
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      hash = "sha256-sxb6nBVoTTOAOs11uwDbtgH9cJ7yc7gwqxhoftgdVMU=";
> +    };
> +
> +    build-system = [ hatchling ];
> +
> +    nativeBuildInputs =
> +      [
> +      ];

```suggestion
```
