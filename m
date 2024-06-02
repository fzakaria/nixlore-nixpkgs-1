From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datatrove: init at 0.2.0
Date: Sun, 02 Jun 2024 17:18:40 +0000
Message-ID: <311867.rc1623583298@nixpkgs.nixlore.dev>
In-Reply-To: <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
References: <311867@nixpkgs.nixlore.dev> <311867.patch.cbf635795d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311867#discussion_r1623583298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datatrove/package.nix b/pkgs/by-name/da/datatrove/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  inherit version;
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "huggingface";
> +    repo = "datatrove";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-2NJja2yWeHOgo1pCuwHN6SgYnsimuZdK0jE8ucTH4r8=";
> +  };

```suggestion
  pyproject = true;

  src = fetchFromGitHub {
    owner = "huggingface";
    repo = "datatrove";
    rev = "refs/tags/v${version}";
    hash = "sha256-2NJja2yWeHOgo1pCuwHN6SgYnsimuZdK0jE8ucTH4r8=";
  };

```
