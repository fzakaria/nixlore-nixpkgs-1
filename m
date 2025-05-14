From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Wed, 14 May 2025 12:50:57 +0000
Message-ID: <404699.rc2088869700@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2088869700
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  libpulseaudio,
> +  portaudio,
> +  qt6,
> +  qt6Packages,
> +  rtaudio,
> +}:
> +
> +stdenv.mkDerivation (finalAttr: {

It doesn't matter but

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
