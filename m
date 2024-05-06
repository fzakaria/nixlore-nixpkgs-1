From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 14:25:54 +0000
Message-ID: <309555.rc1591093705@nixpkgs.nixlore.dev>
In-Reply-To: <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev> <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555#discussion_r1591093705
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "crate-ci";
> +    repo = pname;
> +    rev = "e0a4ba358ac0e6292e750f61b74f77a347eb10ad";
> +    hash = "sha256-HqZYxV2YjnK7Q3A7B6yVFXME0oc3DZ4RfMkDGa2IQxA=";
> +  };
> +  cargoSha256 = "sha256-aqQBkrYI3GGz3qPX6vnoXhEa+BGDbbfZIhmwcQA9qJc=";

```suggestion
  cargoSha256 = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
```
The build failed due to an invalid hash.
