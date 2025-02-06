From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: init at 1.2025.014
Date: Thu, 06 Feb 2025 17:38:20 +0000
Message-ID: <377423.rc1945161993@nixpkgs.nixlore.dev>
In-Reply-To: <377423.patch.62a3d78cb735@nixpkgs.nixlore.dev>
References: <377423@nixpkgs.nixlore.dev> <377423.patch.62a3d78cb735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377423#discussion_r1945161993
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +let
> +  source = import ./source.nix;
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "chatgpt";
> +  version = source.version;

```suggestion
  inherit (source) version;
```
nit.
