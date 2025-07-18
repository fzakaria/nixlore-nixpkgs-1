From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homebox: 0.19.0 -> 0.20.2
Date: Fri, 18 Jul 2025 19:45:33 +0000
Message-ID: <421105.rc2216817529@nixpkgs.nixlore.dev>
In-Reply-To: <421105.patch.c90112d30421@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev> <421105.patch.c90112d30421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105#discussion_r2216817529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -1,34 +1,34 @@
> [...]
>      repo = "homebox";
>      rev = "v${version}";
> -    hash = "sha256-98V2JnxHnMkW8YD8QekNgKeh9aPp0mcosmGh07GAFaU=";
> +    hash = "sha256-6AJYC5SIITLBgYOq8TdwxAvRcyg8MOoA7WUDar9jSxM=";
>    };
>  in
> -buildGo123Module {
> +buildGo124Module {

That is the default now and I think the general guidance from the go team is to unpin it, iirc
