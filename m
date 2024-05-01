From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Wed, 01 May 2024 07:47:14 +0000
Message-ID: <308015.rc1585985737@nixpkgs.nixlore.dev>
In-Reply-To: <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1585985737
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "tt";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "lemnos";
> +    repo = "tt";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-oe0gegMINVmbw1UPvSy9G67D4amQTumlrgvb8H+Y4IM=";

When building locally I get hash mismatch:
```suggestion
    hash = "sha256-vKh19xYBeNqvVFilvA7NeQ34RM5VnwDs+Hu/pe3J0y4=";
```
