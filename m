From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Wed, 29 Jan 2025 12:14:10 +0000
Message-ID: <335846.rc1933773074@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.7d5d4d6e0f3b@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.7d5d4d6e0f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1933773074
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "lib45d";
> +  version = "0.3.6";
> +  src = fetchFromGitHub {
> +    owner = "45Drives";
> +    repo = "lib45d";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
