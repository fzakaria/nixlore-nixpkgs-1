From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:35:20 +0000
Message-ID: <378992.rc1939695272@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.f4305e605c8a@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.f4305e605c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939695272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rumps/default.nix b/pkgs/development/python-modules/rumps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jaredks";
> +    repo = "rumps";
> +    rev = "8730e7cff5768dfabecff478c0d5e3688862c1c6";
> +    hash = "sha256-oNJBpRaCGyOKCgBueRx4YhpNW1OnbIEWEEvlGfyoxUA=";
> +  };
> +
> +  buildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
