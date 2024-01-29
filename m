From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Mon, 29 Jan 2024 19:21:48 +0000
Message-ID: <284617.rc1470090379@nixpkgs.nixlore.dev>
In-Reply-To: <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1470090379
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    "joris2"
> +    "joris3"
> +    "joris4"
> +] originalColorVariants
> +
> +stdenvNoCC.mkDerivation rec {
> +  inherit pname;
> +  version = "unstable-2023-10-04";

```suggestion
  version = "0-unstable-2023-10-04";
```
