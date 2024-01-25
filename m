From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Thu, 25 Jan 2024 14:46:41 +0000
Message-ID: <269409.rc1466483448@nixpkgs.nixlore.dev>
In-Reply-To: <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1466483448
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nazarewk";
> +    repo = "keyring_pass";
> +    rev = "v${version}";
> +    sha256 = "sha256-Sf7eDOB3prH2s6BzdBtxewSweC0ibLXVxNHBJRRaJe4=";

```suggestion
    hadh = "sha256-Sf7eDOB3prH2s6BzdBtxewSweC0ibLXVxNHBJRRaJe4=";
```
