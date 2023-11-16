From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tera-cli: init at 0.2.5
Date: Thu, 16 Nov 2023 09:53:01 +0000
Message-ID: <267852.rc1395436676@nixpkgs.nixlore.dev>
In-Reply-To: <267852.patch.0430dc415ed6@nixpkgs.nixlore.dev>
References: <267852@nixpkgs.nixlore.dev> <267852.patch.0430dc415ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267852#discussion_r1395436676
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tera-cli/package.nix b/pkgs/by-name/te/tera-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tera-cli";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "chevdor";
> +    repo = "tera-cli";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
