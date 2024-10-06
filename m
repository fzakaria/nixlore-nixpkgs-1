From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sarasa-term-nerdfont: init at 1.1.0
Date: Sun, 06 Oct 2024 20:58:00 +0000
Message-ID: <346943.rc1789249474@nixpkgs.nixlore.dev>
In-Reply-To: <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev> <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943#discussion_r1789249474
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenvNoCC, fetchurl, unzip, }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "sarasa-term-sc-nerd";
> +  version = "v1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/laishulu/Sarasa-Term-SC-Nerd/releases/download/${version}/sarasa-term-sc-nerd.ttf.tar.gz";

```suggestion
    url = "https://github.com/laishulu/Sarasa-Term-SC-Nerd/releases/download/v${version}/sarasa-term-sc-nerd.ttf.tar.gz";
```
