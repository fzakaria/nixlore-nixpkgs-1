From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tplay: init at 0.4.5
Date: Wed, 08 Nov 2023 17:22:18 +0000
Message-ID: <266300.rc1386967211@nixpkgs.nixlore.dev>
In-Reply-To: <266300.patch.ad43388e7016@nixpkgs.nixlore.dev>
References: <266300@nixpkgs.nixlore.dev> <266300.patch.ad43388e7016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266300#discussion_r1386967211
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tplay";
> +  version = "0.4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "maxcurzi";
> +    repo = pname;

```suggestion
    repo = "tplay";
```
