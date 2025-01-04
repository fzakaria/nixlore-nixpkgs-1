From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sat, 04 Jan 2025 21:27:46 +0000
Message-ID: <370955.rc1903155588@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1903155588
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    python312
> +    python312Packages.pyyaml
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ libedit ];
> +

```suggestion

  doCheck = true;

```

Looks like upstream has included some tests in the Makefile. Would be great if we also built those.
