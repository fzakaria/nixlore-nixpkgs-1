From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 14:32:57 +0000
Message-ID: <413223.rc2314123625@nixpkgs.nixlore.dev>
In-Reply-To: <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314123625
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-IUeo8B6cjJRvOomTbr9NX6JVeQrO0aRlmLaYDivUqJE=";
> +  };
> +
> +  cargoHash = "sha256-iqTXEab38UUQuNVQmEiRNZHjLxhXk1rIA1ih9U5beHo=";
> +
> +  meta = {
> +    mainProgram = "rinf";
> +    description = "Rust for native business logic, Flutter for flexible and beautiful GUI";

```suggestion
    description = "Framework for creating cross-platform Rust apps leveraging Flutter";
```
Per the [documentation](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description), the `meta.description` attribute should avoid subjective/editorialised language and be objective.
