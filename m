From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 20 Mar 2025 17:22:11 +0000
Message-ID: <388735.rc2006121804@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006121804
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "huggingface";
> +    repo = "trl";
> +    tag = "v${version}";
> +    hash = "sha256-HsSmFXFqDOWVLa6VXdPZVS9C3bjYcsliR0TwNpPiQx4=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [ setuptools-scm ];

same as the `cut-cross-entropy` you can merge these.
