From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extest: init at 1.0.1
Date: Sun, 05 Nov 2023 02:15:28 +0000
Message-ID: <265515.rc1382493534@nixpkgs.nixlore.dev>
In-Reply-To: <265515.patch.d5000301f570@nixpkgs.nixlore.dev>
References: <265515@nixpkgs.nixlore.dev> <265515.patch.d5000301f570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265515#discussion_r1382493534
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extest/package.nix b/pkgs/by-name/ex/extest/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "extest";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Supreeeme";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-bCZesSKgkarofFAVd51gfZTGKlBCkoLTmQave8krO5A=";

```suggestion
    hash = "sha256-bCZesSKgkarofFAVd51gfZTGKlBCkoLTmQave8krO5A=";
```
