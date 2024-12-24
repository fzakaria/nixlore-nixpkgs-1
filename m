From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolve-core: init at 1.6
Date: Tue, 24 Dec 2024 12:16:19 +0000
Message-ID: <364591.rc1896702275@nixpkgs.nixlore.dev>
In-Reply-To: <364591.patch.cca626d84f0b@nixpkgs.nixlore.dev>
References: <364591@nixpkgs.nixlore.dev> <364591.patch.cca626d84f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364591#discussion_r1896702275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evolve-core/package.nix b/pkgs/by-name/ev/evolve-core/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +flutter327.buildFlutterApplication rec {
> +  pname = "evolve-core";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "arcnations-united";
> +    repo = "evolve-core";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
