From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 06:35:11 +0000
Message-ID: <406649.rc2086024693@nixpkgs.nixlore.dev>
In-Reply-To: <406649.patch.576233fa22b9@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev> <406649.patch.576233fa22b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#discussion_r2086024693
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixf-diagnose/package.nix b/pkgs/by-name/ni/nixf-diagnose/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nixf-diagnose";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "inclyc";
> +    repo = "nixf-diagnose";
> +    rev = version;

Seems to be a tag upstream, so this is better:

```suggestion
    tag = version;
```
