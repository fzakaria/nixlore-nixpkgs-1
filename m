From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Sat, 12 Jul 2025 01:13:27 +0000
Message-ID: <377607.rc2202217399@nixpkgs.nixlore.dev>
In-Reply-To: <377607.rc2201537723@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.rc2201537723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2202217399
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -14,19 +15,26 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g/CpSycTCM1i6O7Mir+3huabvr4EXghDApquEUNny8c=";
>    };
>  
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/fishfolk/jumpy/pull/1051.patch?full_index=1";
> +      hash = "sha256-IWjBw1Wj/6CT/x6xm6vfpUMfk7A5/EsdbPDvWywRFc8=";

Merged pull requests are the only valid use case to use a pull request patch url because they will never change.
