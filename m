From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 08:21:52 +0000
Message-ID: <372723.rc1944292488@nixpkgs.nixlore.dev>
In-Reply-To: <372723.patch.22d656db36ab@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.patch.22d656db36ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944292488
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optional-lite/package.nix b/pkgs/by-name/op/optional-lite/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  doCheck = true;
> +

```suggestion

  passthru = {
    updateScript = gitUpdater { rev-prefix = "v"; };
  };

```
