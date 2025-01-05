From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: init at 0.1
Date: Sun, 05 Jan 2025 16:23:23 +0000
Message-ID: <371093.rc1903301700@nixpkgs.nixlore.dev>
In-Reply-To: <371093.patch.f744c156d887@nixpkgs.nixlore.dev>
References: <371093@nixpkgs.nixlore.dev> <371093.patch.f744c156d887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371093#discussion_r1903301700
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "xrizer";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Supreeeme";
> +    repo = "xrizer";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
