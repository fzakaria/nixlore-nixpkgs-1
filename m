From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtee: init at 1.1.3
Date: Thu, 19 Jun 2025 11:01:10 +0000
Message-ID: <417973.rc2156730116@nixpkgs.nixlore.dev>
In-Reply-To: <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
References: <417973@nixpkgs.nixlore.dev> <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417973#discussion_r2156730116
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtee/package.nix b/pkgs/by-name/dt/dtee/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dtee";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "nomis";
> +    repo = "dtee";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```
