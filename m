From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eepers: init at 1.3
Date: Mon, 22 Apr 2024 15:19:21 +0000
Message-ID: <304221.rc1574943846@nixpkgs.nixlore.dev>
In-Reply-To: <304221.patch.3e38aff7f898@nixpkgs.nixlore.dev>
References: <304221@nixpkgs.nixlore.dev> <304221.patch.3e38aff7f898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304221#discussion_r1574943846
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "eepers";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "tsoding";
> +    repo = "eepers";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
