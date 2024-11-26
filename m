From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Tue, 26 Nov 2024 18:08:27 +0000
Message-ID: <348822.rc1859028912@nixpkgs.nixlore.dev>
In-Reply-To: <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev> <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#discussion_r1859028912
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "razer-cli";
> +  version = "0-unstable-2024-04-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "lolei";
> +    repo = pname;

`repo = pname;` is an antipattern
```suggestion
    repo = "razer-cli";
```
