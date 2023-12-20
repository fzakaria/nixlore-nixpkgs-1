From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 00:06:29 +0000
Message-ID: <269247.rc1432051623@nixpkgs.nixlore.dev>
In-Reply-To: <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev> <269247.patch.a5bd05ad09b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#discussion_r1432051623
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation (self: {
> +  pname = "louvre";
> +  version = "1.1.0-1";
> +  rev = "v${self.version}";
> +  hash = "sha256-HwvX0ykl2+4MBcIixmEknFtsB0QC4w1QDzQz1589bl0=";
> +
> +  src = fetchFromGitHub {
> +    inherit (self) rev hash;

```suggestion

  src = fetchFromGitHub {
    rev = "v${self.version}";
    hash = "sha256-HwvX0ykl2+4MBcIixmEknFtsB0QC4w1QDzQz1589bl0=";
```
same here
