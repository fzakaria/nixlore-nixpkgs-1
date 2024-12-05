From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argon: init at 2.0.21
Date: Thu, 05 Dec 2024 19:48:02 +0000
Message-ID: <351091.rc1871986892@nixpkgs.nixlore.dev>
In-Reply-To: <351091.patch.7e78a8175508@nixpkgs.nixlore.dev>
References: <351091@nixpkgs.nixlore.dev> <351091.patch.7e78a8175508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351091#discussion_r1871986892
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argon/package.nix b/pkgs/by-name/ar/argon/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "argon";
> +  version = "2.0.21";
> +
> +  src = fetchFromGitHub {
> +    owner = "argon-rbx";
> +    repo = "argon";
> +    rev = version;

nit
```suggestion
    rev = "refs/tags/${version}";
```
