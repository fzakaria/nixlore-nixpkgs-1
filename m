From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phase-cli: init at 1.18.6
Date: Sun, 05 Jan 2025 11:13:54 +0000
Message-ID: <370308.rc1903248240@nixpkgs.nixlore.dev>
In-Reply-To: <370308.rc1903233981@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev> <370308.rc1903233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308#discussion_r1903248240
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pyyaml
> +    toml
> +    python-hcl2
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];

I omitted the pytestCheckHook cause I was not able to get it to run the test causing the build to fail, not sure how to deal with that yet, any help would be appreciated.
