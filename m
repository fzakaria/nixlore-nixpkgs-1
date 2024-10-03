From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:02:44 +0000
Message-ID: <346043.rc1786841625@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786114240@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786114240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786841625
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +  ];
> +
> +  __structuredAttrs = true;

This is a regular `mkDerivation`. It’s technically not a source release.
