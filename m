From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 10:47:26 +0000
Message-ID: <388609.rc1987041729@nixpkgs.nixlore.dev>
In-Reply-To: <388609.patch.7b96cf640e69@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev> <388609.patch.7b96cf640e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609#discussion_r1987041729
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    dbus-python
> +    pygobject3
> +  ];

Why not `dependencies`?
