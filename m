From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] id3: init at 0.81
Date: Wed, 30 Oct 2024 09:33:04 +0000
Message-ID: <342634.rc1822214903@nixpkgs.nixlore.dev>
In-Reply-To: <342634.patch.84c96dc458e2@nixpkgs.nixlore.dev>
References: <342634@nixpkgs.nixlore.dev> <342634.patch.84c96dc458e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342634#discussion_r1822214903
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/id3/package.nix b/pkgs/by-name/id/id3/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "id3";
> +  version = "0.81";
> +
> +  src = fetchFromGitHub {
> +    owner = "squell";
> +    repo = "id3";
> +    rev = "${version}";
> +    sha256 = "+h1wwgTB7CpbjyUAK+9BNRhmy83D+1I+cZ70E1m3ENk=";

```suggestion
    hash = "sha256-+h1wwgTB7CpbjyUAK+9BNRhmy83D+1I+cZ70E1m3ENk=";
```
