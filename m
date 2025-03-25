From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Tue, 25 Mar 2025 06:44:42 +0000
Message-ID: <392965.rc2011426538@nixpkgs.nixlore.dev>
In-Reply-To: <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev> <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#discussion_r2011426538
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "krep";
> +  version = "0.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "davidesantangelo";
> +    repo = "krep";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
