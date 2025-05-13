From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.1
Date: Tue, 13 May 2025 23:44:49 +0000
Message-ID: <406881.rc2087777483@nixpkgs.nixlore.dev>
In-Reply-To: <406881.patch.191a76089168@nixpkgs.nixlore.dev>
References: <406881@nixpkgs.nixlore.dev> <406881.patch.191a76089168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406881#discussion_r2087777483
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ty";
> +  version = "0.0.1-alpha.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "astral-sh";
> +    repo = "ruff";
> +    rev = "f8890b70c35b2d05a8fa21958077de2aab5ba2ad";

Might be worth adding a comment explaining how to get this:
```suggestion
    # From the ruff submodule in the ty repo
    rev = "f8890b70c35b2d05a8fa21958077de2aab5ba2ad";
```
