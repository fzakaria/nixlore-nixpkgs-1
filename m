From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Tue, 16 Jul 2024 14:03:27 +0000
Message-ID: <327592.rc1679466295@nixpkgs.nixlore.dev>
In-Reply-To: <327592.patch.c6ede05a87d8@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.patch.c6ede05a87d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1679466295
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,38 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
> -    hash = "sha256-JZTiYcea5ik8a4RmNLxZcuea7spGWftUGRiRW2Ive7c=";
> +  src = fetchFromGitHub {
> +    owner = "ATLauncher";
> +    repo = "ATLauncher";
> +    rev = "v${version}";
> +    sha256 = "sha256-EMV/M5W/acJaQJsi4COoRQC2YVfuJG9HGcwvGfakoNo=";

```suggestion
    hash = "sha256-EMV/M5W/acJaQJsi4COoRQC2YVfuJG9HGcwvGfakoNo=";
```
