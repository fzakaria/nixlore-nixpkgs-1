From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Tue, 17 Dec 2024 01:50:07 +0000
Message-ID: <364975.rc1887790295@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1887722910@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1887722910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887790295
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gen/package.nix b/pkgs/by-name/ge/gen/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "gen";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "NewDawn0";
> +    repo = "gen";
> +    rev = "v1.0.0";
> +    sha256 = lib.fakeHash;

Oh, my bad the fake hash was for testing, I'll fix it right away
I'm still somewhat new to nix, could you explain to me what the shellinit in nix is or link me the relevant resources on shellinit, so I can read up on it and apply the suggested changes. Is it special to nix or is it the like the .bashrc or .zshrc for the user's current shell?
