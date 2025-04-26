From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxide: init at version 0.9.0
Date: Sat, 26 Apr 2025 10:18:25 +0000
Message-ID: <398458.rc2061251689@nixpkgs.nixlore.dev>
In-Reply-To: <398458.patch.8136edaec22e@nixpkgs.nixlore.dev>
References: <398458@nixpkgs.nixlore.dev> <398458.patch.8136edaec22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398458#discussion_r2061251689
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doxide/package.nix b/pkgs/by-name/do/doxide/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  icu,
> +}:
> +
> +let
> +  cli11 = fetchFromGitHub {
> +    owner = "CLIUtils";
> +    repo = "CLI11";
> +    rev = "291c58789c031208f08f4f261a858b5b7083e8e2";

Why not using `v2.5.0` tag? (similar question for the other below)
