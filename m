From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certdump: unstable-2023-07-12 -> 0-unstable-2023-12-25
Date: Thu, 31 Oct 2024 06:25:04 +0000
Message-ID: <352540.rc1823821147@nixpkgs.nixlore.dev>
In-Reply-To: <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
References: <352540@nixpkgs.nixlore.dev> <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352540#discussion_r1823821147
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "certdump";
> +  version = "unstable-2023-12-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "secana";
> +    repo = "CertDump";
> +    rev = "a834da24ee18503109631d836540a2b0cb481517";
> +    sha256 = "sha256-86s6KLP0DliKOr0fVId7SGN333b7HkiL5p/q0vazwMc=";

```suggestion
    hash = "sha256-86s6KLP0DliKOr0fVId7SGN333b7HkiL5p/q0vazwMc=";
```
https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
