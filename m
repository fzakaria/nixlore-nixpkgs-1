From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nostui: init 0.1.0
Date: Tue, 30 Jul 2024 22:28:06 +0000
Message-ID: <328039.rc1697671891@nixpkgs.nixlore.dev>
In-Reply-To: <328039.patch.dbed17752849@nixpkgs.nixlore.dev>
References: <328039@nixpkgs.nixlore.dev> <328039.patch.dbed17752849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328039#discussion_r1697671891
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nostui/package.nix b/pkgs/by-name/no/nostui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nostui";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "akiomik";
> +    repo = pname;

this is considered an antipattern

```suggestion
    repo = "nostui";
```
