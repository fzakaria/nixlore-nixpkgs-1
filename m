From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Fri, 12 Jan 2024 18:39:54 +0000
Message-ID: <278549.rc1450803748@nixpkgs.nixlore.dev>
In-Reply-To: <278549.rc1450789427@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.rc1450789427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1450803748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldfags = [ "-s" "-w" ];
> +
> +  checkFlags = [
> +    # Test tries to find files using git
> +    "-skip=^TestGoldens"
> +  ];
> +
> +  meta = {

![image](https://github.com/NixOS/nixpkgs/assets/131599/4d6efe76-659b-44bf-a554-475820ce84a1)

Remains to be seen, if it will be useful down the road, but at least it exists. Nobody prevents anyone from putting a more complete changelog into the tag.
