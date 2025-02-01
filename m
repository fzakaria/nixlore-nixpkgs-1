From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sat, 01 Feb 2025 20:53:51 +0000
Message-ID: <378350.rc1938343800@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.c823d3ae1a9f@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.c823d3ae1a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938343800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libnick";
> +  version = "2025.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NickvisionApps";
> +    repo = "libnick";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
