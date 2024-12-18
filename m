From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Wed, 18 Dec 2024 14:11:32 +0000
Message-ID: <350730.rc1890306010@nixpkgs.nixlore.dev>
In-Reply-To: <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1890306010
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/whoogle-search.nix b/nixos/tests/whoogle-search.nix
> @@ -0,0 +1,25 @@
> [...]
> +    nodes.machine =
> +      { pkgs, ... }:
> +      {
> +        services.whoogle-search = {
> +          enable = true;
> +          port = 5000;
> +          listenAddress = "127.0.0.1";
> +          httpsOnly = false;

```suggestion
```
