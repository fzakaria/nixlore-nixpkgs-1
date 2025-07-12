From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sat, 12 Jul 2025 20:49:34 +0000
Message-ID: <424674.rc2202912787@nixpkgs.nixlore.dev>
In-Reply-To: <424674.r3013524655@nixpkgs.nixlore.dev>
References: <424674@nixpkgs.nixlore.dev> <424674.r3013524655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424674#discussion_r2202912787
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wahjam/default.nix b/pkgs/applications/audio/wahjam/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "20230530";
> +
> +  src = fetchFromGitHub {
> +    owner = "wahjam";
> +    repo = "wahjam";
> +    rev = "4fde74d";
> +    sha256 = "sha256-WYfLQxToyjAE+R2eaBKpDJGfkvrOTza8a6JbN9AL3aE=";
> +  };

```suggestion
  version = "1.3.1-unstable-2023-05-30";

  src = fetchFromGitHub {
    owner = "wahjam";
    repo = "wahjam";
    rev = "4fde74da3be1fa53cdc2d3bc4b577b40951d6809";
    hash = "sha256-WYfLQxToyjAE+R2eaBKpDJGfkvrOTza8a6JbN9AL3aE=";
  };
```
