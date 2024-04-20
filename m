From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbtuifm: init at 0.5.8
Date: Sat, 20 Apr 2024 11:55:37 +0000
Message-ID: <305495.rc1573261278@nixpkgs.nixlore.dev>
In-Reply-To: <305495.rc1573228271@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev> <305495.rc1573228271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495#discussion_r1573261278
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +}:
> +buildGoModule rec {
> +  pname = "adbtuifm";
> +  version = "v0.5.8";
> +  src = fetchFromGitHub {
> +    owner = "darkhz";
> +    repo = pname;

That makes sense, it is a really small thing but I do see how it can have a sizeable impact on maintaining packages
