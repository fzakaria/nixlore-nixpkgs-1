From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Thu, 18 Jul 2024 09:13:02 +0000
Message-ID: <280260.rc1682497118@nixpkgs.nixlore.dev>
In-Reply-To: <280260.rc1677972747@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev> <280260.rc1677972747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#discussion_r1682497118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
> @@ -1,32 +1,41 @@
> [...]
>  
>    ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
>  
>    # Depends on docker
>    doCheck = false;
>  
> +  buildInputs = [
> +    python3

> Is just mentioning it in makeBinPath enough to make it available at runtime?

yes
