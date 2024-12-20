From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Fri, 20 Dec 2024 03:40:02 +0000
Message-ID: <366601.rc1893439026@nixpkgs.nixlore.dev>
In-Reply-To: <366601.rc1893247678@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.rc1893247678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1893439026
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ashell";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MalpenZibo";
> +    repo = "ashell";
> +    rev = version;

you're right! Sorry, I was kinda mindlessly copying from [bat](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ba/bat/package.nix#L81).
