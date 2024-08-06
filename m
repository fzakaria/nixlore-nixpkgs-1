From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Tue, 06 Aug 2024 20:42:05 +0000
Message-ID: <332726.rc1706089498@nixpkgs.nixlore.dev>
In-Reply-To: <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706089498
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-NUIlJ+N2/6kz3rI0oc7bfYVWnMkZhvfljQ6zSwBPkWo=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [
> +    wheel
> +    pytest-runner
> +  ];

These deps seems weird, I believe you can substitute out the `pytest-runner` of `setup_requires` at it's not a real dependency?
