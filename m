From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gssp-recoll: init at 1.1.3
Date: Tue, 27 May 2025 15:41:30 +0000
Message-ID: <411382.rc2109544482@nixpkgs.nixlore.dev>
In-Reply-To: <411382.patch.d7b7a0d16ecf@nixpkgs.nixlore.dev>
References: <411382@nixpkgs.nixlore.dev> <411382.patch.d7b7a0d16ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411382#discussion_r2109544482
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssp-recoll/package.nix b/pkgs/by-name/gs/gssp-recoll/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  wrapGAppsNoGuiHook,
> +  gobject-introspection,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gssp-recoll";
> +  version = "1.1.3";
> +  src = fetchurl {
> +    url = "https://www.recoll.org//downloads/src/gssp-recoll-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://www.recoll.org/downloads/src/gssp-recoll-${finalAttrs.version}.tar.gz";
```
