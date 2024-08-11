From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-cli: init at 0.1.1
Date: Sun, 11 Aug 2024 13:50:00 +0000
Message-ID: <333198.rc1712991407@nixpkgs.nixlore.dev>
In-Reply-To: <333198.rc1712984911@nixpkgs.nixlore.dev>
References: <333198@nixpkgs.nixlore.dev> <333198.rc1712984911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333198#discussion_r1712991407
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  darwin,
> +}:
> +let
> +  version = "0.1.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "forgejo-cli";
> +  inherit version;

Oh wait, nevermind, it does[^1]. Guess you prefer `let in` over `rec`.
Any particular reason?

[^1]:  edit: because you changed the suggestion below to use `v${version}` instead of `${src.rev}` /shrug
