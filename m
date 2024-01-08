From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edgedb: 3.4.0 -> 4.0.2
Date: Mon, 08 Jan 2024 01:48:58 +0000
Message-ID: <277193.rc1444118829@nixpkgs.nixlore.dev>
In-Reply-To: <277193.patch.ebb198fb483e@nixpkgs.nixlore.dev>
References: <277193@nixpkgs.nixlore.dev> <277193.patch.ebb198fb483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277193#discussion_r1444118829
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -68,6 +68,6 @@ rustPlatform.buildRustPackage rec {
>      description = "EdgeDB cli";
>      homepage = "https://www.edgedb.com/docs/cli/index";
>      license = with licenses; [ asl20 /* or */ mit ];
> -    maintainers = [ maintainers.ranfdev ];
> +    maintainers = with maintainers; [ ahirner kirillrd ];

```suggestion
    maintainers = with maintainers; [ ahirner kirillrdy ];
```
