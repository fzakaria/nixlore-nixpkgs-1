From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Sat, 04 May 2024 16:21:50 +0000
Message-ID: <308951.rc1590013239@nixpkgs.nixlore.dev>
In-Reply-To: <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1590013239
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +let
> +  # follow revisions defined in .wrap files
> +  debugbreak = fetchFromGitHub {
> +    owner = "MrAnno";
> +    repo = "debugbreak";
> +    rev = "83bf7e933311b88613cbaadeced9c2e2c811054a";
> +    sha256 = "sha256-OPrPGBUZN73Nl5NMEf/nME843yTolt913yjut3rAos0=";

```suggestion
    hash = "sha256-OPrPGBUZN73Nl5NMEf/nME843yTolt913yjut3rAos0=";
```
