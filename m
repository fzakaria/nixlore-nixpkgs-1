From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Mon, 19 May 2025 12:37:36 +0000
Message-ID: <408696.rc2095616617@nixpkgs.nixlore.dev>
In-Reply-To: <408696.patch.81c5a3493250@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.patch.81c5a3493250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r2095616617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sxwm";
> +  version = "1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "uint23";
> +    repo = "sxwm";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
