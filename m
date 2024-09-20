From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench-ai: init at 1.1.0
Date: Fri, 20 Sep 2024 14:29:45 +0000
Message-ID: <343152.rc1768734944@nixpkgs.nixlore.dev>
In-Reply-To: <343152.rc1767984323@nixpkgs.nixlore.dev>
References: <343152@nixpkgs.nixlore.dev> <343152.rc1767984323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343152#discussion_r1768734944
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geekbench-ai/package.nix b/pkgs/by-name/ge/geekbench-ai/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  libgcc,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "geekbench-ai";
> +  version = "1.1.0";
> +
> +  src = fetchzip {

-1. This is what fetchzip is made for.
