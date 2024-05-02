From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugin.fish-git-abbr: init at 0.2.1-unstable-2023-06-19
Date: Thu, 02 May 2024 12:44:03 +0000
Message-ID: <297873.rc1587574173@nixpkgs.nixlore.dev>
In-Reply-To: <297873.patch.a5d9c6fcc275@nixpkgs.nixlore.dev>
References: <297873@nixpkgs.nixlore.dev> <297873.patch.a5d9c6fcc275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297873#discussion_r1587574173
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/git-abbr.nix b/pkgs/shells/fish/plugins/git-abbr.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "lewisacidic";
> +    repo = "fish-git-abbr";
> +    rev = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
> +    sha256 = "sha256-6z3Wr2t8CP85xVEp6UCYaM2KC9PX4MDyx19f/wjHkb0=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Abbreviations for git for the fish shell 🐟.";

```suggestion
    description = "Abbreviations for git for the fish shell 🐟";
```
Could you please remove a trailing period?
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
