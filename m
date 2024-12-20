From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve: init at 0.6.1-unstable-2025-01-06
Date: Fri, 20 Dec 2024 15:02:44 +0000
Message-ID: <331070.rc1894046472@nixpkgs.nixlore.dev>
In-Reply-To: <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
References: <331070@nixpkgs.nixlore.dev> <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331070#discussion_r1894046472
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve/package.nix b/pkgs/by-name/si/sieve/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "sieve";
> +  version = "0.6.1-unstable-2024-07-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "thsmi";
> +    repo = pname;

It's better to use a string literal here (see https://github.com/NixOS/nixpkgs/issues/277994)

```suggestion
    repo = "sieve";
```
