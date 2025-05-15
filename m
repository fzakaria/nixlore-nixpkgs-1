From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] degit-rs: init at 0.1.2-unstable-2021-09-22
Date: Thu, 15 May 2025 14:31:07 +0000
Message-ID: <407279.rc2091329764@nixpkgs.nixlore.dev>
In-Reply-To: <407279.rc2090966453@nixpkgs.nixlore.dev>
References: <407279@nixpkgs.nixlore.dev> <407279.rc2090966453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407279#discussion_r2091329764
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degit-rs/package.nix b/pkgs/by-name/de/degit-rs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "psnszsn";
> +    repo = "degit-rs";
> +    rev = "c7dbeb75131510a79400838e081b90665c654c80";
> +    hash = "sha256-swyfKnYQ+I4elnDnJ0yPDUryiFXEVnrGt9xHWiEe6wo=";
> +  };
> +
> +  sourceRoot = finalAttrs.src.name;

> emmm, it can not find the cargo lock file if the `sourceRoot` is not set.

it's my fault.
