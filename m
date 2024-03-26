From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Ogen package
Date: Tue, 26 Mar 2024 17:22:46 +0000
Message-ID: <299164.rc1539775889@nixpkgs.nixlore.dev>
In-Reply-To: <299164.patch.360e95fb4803@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev> <299164.patch.360e95fb4803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164#discussion_r1539775889
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ogen/default.nix b/pkgs/tools/networking/ogen/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  subPackages = ["cmd/ogen"];
> +
> +  meta = with lib; {
> +    description = "OpenAPI v3 code generator for go";
> +    homepage = "https://github.com/ogen-go/ogen";
> +  };

Suggest you add the following meta attributes:

- [changelog](https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog),
- [license](https://nixos.org/manual/nixpkgs/stable/#var-meta-license),
- [maintainers](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers),
- [mainProgram](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram) and
- [platforms](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms).
