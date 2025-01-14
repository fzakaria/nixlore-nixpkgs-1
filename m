From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: 1.10.0 -> 1.11.0
Date: Tue, 14 Jan 2025 15:28:51 +0000
Message-ID: <373756.rc1915046944@nixpkgs.nixlore.dev>
In-Reply-To: <373756.patch.cb3b86099bb3@nixpkgs.nixlore.dev>
References: <373756@nixpkgs.nixlore.dev> <373756.patch.cb3b86099bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373756#discussion_r1915046944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disko/package.nix b/pkgs/by-name/di/disko/package.nix
> @@ -12,12 +12,12 @@
> [...]
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "disko";
> -  version = "1.10.0";
> +  version = "1.11.0";
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "disko";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
