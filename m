From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Sun, 29 Dec 2024 03:48:51 +0000
Message-ID: <368980.rc1899056814@nixpkgs.nixlore.dev>
In-Reply-To: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1899056814
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "ficsit-cli";
> +  version = "v0.6.0";
> +  commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";
> +
> +  src = fetchFromGitHub {
> +    owner = "satisfactorymodding";
> +    repo = "ficsit-cli";
> +    rev = commit;

Why not use the named tag?
```suggestion
    tag = "v${version}";
```
