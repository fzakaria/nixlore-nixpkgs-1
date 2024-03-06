From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pandoc: init at 0.5.0
Date: Wed, 06 Mar 2024 20:45:07 +0000
Message-ID: <292105.rc1515132927@nixpkgs.nixlore.dev>
In-Reply-To: <292105.patch.4205f78fd140@nixpkgs.nixlore.dev>
References: <292105@nixpkgs.nixlore.dev> <292105.patch.4205f78fd140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292105#discussion_r1515132927
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdbook-pandoc";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "max-heller";
> +    repo = pname;

```suggestion
    repo = "mdbook-pandoc";
```
`repo = pname` is discoraged #277994
