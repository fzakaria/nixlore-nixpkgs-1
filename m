From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Sun, 07 Jan 2024 19:09:11 +0000
Message-ID: <266687.rc1444056885@nixpkgs.nixlore.dev>
In-Reply-To: <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1444056885
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "cosmic-bg";
> +  version = "unstable-2023-10-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = pname;
> +    rev = "6a6fe4e387e46c2e159df56a9768220a6269ccf4";
> +    sha256 = "sha256-fdRFndhwISmbTqmXfekFqh+Wrtdjg3vSZut4IAQUBbA=";

`sha256` attribute is legacy.

```suggestion
    hash = "sha256-fdRFndhwISmbTqmXfekFqh+Wrtdjg3vSZut4IAQUBbA=";
```
