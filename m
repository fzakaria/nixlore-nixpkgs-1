From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrocli: init at 0.4.1
Date: Sun, 05 Jan 2025 16:05:17 +0000
Message-ID: <371166.rc1903299155@nixpkgs.nixlore.dev>
In-Reply-To: <371166.patch.68cf7cac1d50@nixpkgs.nixlore.dev>
References: <371166@nixpkgs.nixlore.dev> <371166.patch.68cf7cac1d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371166#discussion_r1903299155
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrocli/package.nix b/pkgs/by-name/ni/nitrocli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "nitrocli";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "d-e-s-o";
> +    repo = "nitrocli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
