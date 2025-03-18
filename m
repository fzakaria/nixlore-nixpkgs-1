From: "Kairixir" <Kairixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 4.0.0 -> 4.0.2
Date: Tue, 18 Mar 2025 12:05:58 +0000
Message-ID: <390194.rc2000900081@nixpkgs.nixlore.dev>
In-Reply-To: <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
References: <390194@nixpkgs.nixlore.dev> <390194.patch.4a53aca1b958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390194#discussion_r2000900081
X-GitHub-Login: Kairixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -84,28 +84,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          };
>      in
>      {
>        "aarch64-linux" = fetchArtifact {
> -        filename = "Spotube-linux-aarch64.deb";
> -        hash = "sha256-q+0ah6C83zVdrWWMmaBvZebRQP0Ie83Ewp7hjnp2NPw=";
> +        suffix = "linux-aarch64.deb";
> +        hash = "sha256-/ScJJa3NVwMiQ1VzOBqMnI8KxiEzlIbhaYW1Om25aTg=";

```suggestion
        hash = "sha256-zoJ0WPui6KdUyML47RbEBNySTZ8FvStYAOj1mndjh1s=";
```
