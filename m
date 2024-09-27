From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 10:04:18 +0000
Message-ID: <338374.rc1778368314@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.c1dfd135c098@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.c1dfd135c098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778368314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps-printer-app/package.nix b/pkgs/by-name/ps/ps-printer-app/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenPrinting";
> +    repo = "ps-printer-app";
> +    rev = "4a54b0fca81209820a2e6cd9de21d36d9af5b8d9";
> +    hash = "sha256-WYie9oXWWJJnV2hgG5+76iWYOfDnIRjYE6uYdRQMGYg=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

```
