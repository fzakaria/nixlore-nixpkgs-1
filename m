From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Wed, 23 Oct 2024 09:05:12 +0000
Message-ID: <349522.rc1812274932@nixpkgs.nixlore.dev>
In-Reply-To: <349522.patch.56f7815a1f2c@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.patch.56f7815a1f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1812274932
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "tpi";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "turing-machines";
> +    repo = "tpi";
> +    rev = "v1.0.6";
> +    sha256 = "1ax43dbyy41awf7s5x6kcx96dwjl3d2iir1l3qdqlbw9g1ps8jmf";

```suggestion
    hash = "sha256-rkqkb3iJL4obHjTkGEUbVPJmUmfT9KKP4yoQ71cbpKs=";
```
