From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.morph-browser: init at 1.1.0
Date: Mon, 05 Feb 2024 18:08:49 +0000
Message-ID: <262433.rc1478677966@nixpkgs.nixlore.dev>
In-Reply-To: <262433.patch.a8069ff58a85@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev> <262433.patch.a8069ff58a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433#discussion_r1478677966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    lomiri-ui-toolkit
> +    qtquickcontrols2
> +    qtsystems
> +  ];
> +
> +  nativeCheckInputs = [
> +    (python3.withPackages (ps: with ps; [
> +      flake8

We don't want to run linters as part of the tests
