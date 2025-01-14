From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Tue, 14 Jan 2025 19:11:33 +0000
Message-ID: <366190.rc1915466532@nixpkgs.nixlore.dev>
In-Reply-To: <366190.patch.eb58cf834704@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.patch.eb58cf834704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1915466532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  passthru.tests = nixosTests.bird;
> +
> +  meta = with lib; {
> +    changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
> +    description = "BIRD Internet Routing Daemon";
> +    homepage = "http://bird.network.cz";

```suggestion
    homepage = "https://bird.network.cz/";
```
