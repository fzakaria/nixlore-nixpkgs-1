From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-autoinherit: Init 0.1.4
Date: Fri, 22 Mar 2024 22:13:57 +0000
Message-ID: <298011.rc1536272190@nixpkgs.nixlore.dev>
In-Reply-To: <298011.patch.3bd4065c22b2@nixpkgs.nixlore.dev>
References: <298011@nixpkgs.nixlore.dev> <298011.patch.3bd4065c22b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298011#discussion_r1536272190
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-autoinherit/package.nix b/pkgs/by-name/ca/cargo-autoinherit/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-jhi+7lR8JiZDgYYDBBioCPYyKwDz5zH6NkP/yOxpFAg=";
> +  };
> +
> +  cargoHash = "sha256-8uJZ/ZHb2TnFJqgBsF1HBAWc+MNZoxaxXInp1T3Zd34=";
> +
> +  meta = with lib; {
> +    description = "A Cargo subcommand to automatically DRY up your `Cargo.toml` manifests in a workspace.";

```suggestion
    description = "A Cargo subcommand to automatically DRY up your `Cargo.toml` manifests in a workspace";
```
