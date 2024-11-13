From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twig-language-server: init at 0.5.1
Date: Wed, 13 Nov 2024 13:32:23 +0000
Message-ID: <355056.rc1840287745@nixpkgs.nixlore.dev>
In-Reply-To: <355056.patch.1b31d43bdca9@nixpkgs.nixlore.dev>
References: <355056@nixpkgs.nixlore.dev> <355056.patch.1b31d43bdca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355056#discussion_r1840287745
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twig-language-server/package.nix b/pkgs/by-name/tw/twig-language-server/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "twig-language-server";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kaermorchen";
> +    repo = pname;

```suggestion
    repo = "twig-language-server";
```
