From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanobench: init at 4.3.11
Date: Thu, 16 Jan 2025 17:39:50 +0000
Message-ID: <374269.rc1918952634@nixpkgs.nixlore.dev>
In-Reply-To: <374269.patch.e356d3187c68@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev> <374269.patch.e356d3187c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269#discussion_r1918952634
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "nanobench";
> +  version = "4.3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "martinus";
> +    repo = "nanobench";
> +    rev = "v${version}";
> +    sha256 = "sha256-6OoVU31cNY0pIYpK/PdB9Qej+9IJo7+fHFQCTymBVrk=";

```suggestion
    tag = "v${version}";
    hash = "sha256-6OoVU31cNY0pIYpK/PdB9Qej+9IJo7+fHFQCTymBVrk=";
```
Use modern attributes for specifying the tag and the version
