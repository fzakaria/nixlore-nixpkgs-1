From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foliate: 2.6.4 -> 3.0.1
Date: Wed, 22 Nov 2023 11:02:28 +0000
Message-ID: <267929.rc1401877035@nixpkgs.nixlore.dev>
In-Reply-To: <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
References: <267929@nixpkgs.nixlore.dev> <267929.patch.fb87c6f737b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267929#discussion_r1401877035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -1,43 +1,70 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    python3
> +    wrapGAppsHook
> +
> +    cmake
> +    libadwaita

Runtime dependencies should go to `buildInputs`, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md.
