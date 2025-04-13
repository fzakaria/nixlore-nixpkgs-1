From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shh: init at 2025.4.12
Date: Sun, 13 Apr 2025 12:08:40 +0000
Message-ID: <396491.rc2041110585@nixpkgs.nixlore.dev>
In-Reply-To: <396491.patch.fdeb7deaf9dc@nixpkgs.nixlore.dev>
References: <396491@nixpkgs.nixlore.dev> <396491.patch.fdeb7deaf9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396491#discussion_r2041110585
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "shh";
> +  version = "2025.3.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "desbma";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
