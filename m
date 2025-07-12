From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sat, 12 Jul 2025 01:41:06 +0000
Message-ID: <424406.rc2202228686@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2202228686
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "foks-proj";
> +    repo = "go-foks";
> +    rev = "v${version}";
> +    hash = "sha256-nSnbWlwo+Xu3nrX68fmTngWeG2SNCVPBUBf1eI8I9n8=";
> +  };
> +
> +  vendorHash = "sha256-4/6UEsUqqhIEYnj4ja1JD2lObGdBcL70x4zxxO4vdEY=";

```suggestion
  vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
```
