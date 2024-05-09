From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inhibridge: init at 0.3.0
Date: Thu, 09 May 2024 17:37:08 +0000
Message-ID: <268276.rc1595771377@nixpkgs.nixlore.dev>
In-Reply-To: <268276.patch.0407dd70a52d@nixpkgs.nixlore.dev>
References: <268276@nixpkgs.nixlore.dev> <268276.patch.0407dd70a52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268276#discussion_r1595771377
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inhibridge/package.nix b/pkgs/by-name/in/inhibridge/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "inhibridge";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "Scrumplex";
> +    repo = "inhibridge";
> +    rev = version;

use `finalAttrs` instead of `rec`
```suggestion
    rev = finalAttrs.version;
```
