From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 14:27:07 +0000
Message-ID: <413223.rc2314111820@nixpkgs.nixlore.dev>
In-Reply-To: <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314111820
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-iqTXEab38UUQuNVQmEiRNZHjLxhXk1rIA1ih9U5beHo=";
> +
> +  meta = {
> +    mainProgram = "rinf";
> +    description = "Rust for native business logic, Flutter for flexible and beautiful GUI";
> +    homepage = "https://rinf.cunarist.com";

```suggestion
    homepage = "https://rinf.cunarist.com";
    changelog = "https://github.com/cunarist/rinf/releases/tag/v${version}";
```
From @aljazerzen's [PR](https://www.github.com/NixOS/nixpkgs/pull/439186).
