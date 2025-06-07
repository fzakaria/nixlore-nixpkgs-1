From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Sat, 07 Jun 2025 14:05:01 +0000
Message-ID: <370468.rc2133852744@nixpkgs.nixlore.dev>
In-Reply-To: <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev> <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#discussion_r2133852744
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "sillytavern";
> +  version = "1.13.0";
> +  src = fetchFromGitHub {
> +    owner = "SillyTavern";
> +    repo = "SillyTavern";
> +    tag = version;
> +    sha256 = "sha256-HUlypAPadlad12J60Xfa30qE18II6MceVYkMqANWlyI=";

```suggestion
    hash = "sha256-HUlypAPadlad12J60Xfa30qE18II6MceVYkMqANWlyI=";
```
