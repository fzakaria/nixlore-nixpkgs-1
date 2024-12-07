From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-sieve: init at 0.10
Date: Sat, 07 Dec 2024 11:37:48 +0000
Message-ID: <361940.rc1874402208@nixpkgs.nixlore.dev>
In-Reply-To: <361940.patch.83ef6e599442@nixpkgs.nixlore.dev>
References: <361940@nixpkgs.nixlore.dev> <361940.patch.83ef6e599442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361940#discussion_r1874402208
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "check-sieve";
> +  version = "0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "dburkart";
> +    repo = "check-sieve";
> +    rev = "check-sieve-${version}";

```suggestion
    tag = "check-sieve-${version}";
```

(Make sure you are on latest checkout, rebase if not)
