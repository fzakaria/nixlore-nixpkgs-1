From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 05 Mar 2024 08:54:41 +0000
Message-ID: <292527.rc1512388507@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1511902694@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1511902694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1512388507
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +    stdenv.cc.cc.lib
> +    wrapGAppsHook

My bad, I was testing something different at the beginning and forgot to remove those deps!
