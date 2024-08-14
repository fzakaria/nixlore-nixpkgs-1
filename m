From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Wed, 14 Aug 2024 16:55:16 +0000
Message-ID: <332733.rc1717267813@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1717267813
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,26 +1,33 @@
> [...]
> +  version = "1.14.0-2";
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://github.com/msojocs/bilibili-linux/releases/download/v${version}/io.github.msojocs.bilibili_${version}_amd64.deb";
> +      hash = "sha256-QQMdEpKE7r/fPMaX/yEoaa7KjilhiPMYLRvGPkv1jds=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/msojocs/bilibili-linux/releases/download/v${version}/io.github.msojocs.bilibili_${version}_amd64.deb";

Is that right? The aarch64 source seems to point to `..._amd64.deb`.
