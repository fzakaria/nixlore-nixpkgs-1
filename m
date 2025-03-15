From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redis-dump-go: init at 0.8.2
Date: Sat, 15 Mar 2025 01:27:41 +0000
Message-ID: <385110.rc1996488070@nixpkgs.nixlore.dev>
In-Reply-To: <385110.patch.5f5283898981@nixpkgs.nixlore.dev>
References: <385110@nixpkgs.nixlore.dev> <385110.patch.5f5283898981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385110#discussion_r1996488070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis-dump-go/package.nix b/pkgs/by-name/re/redis-dump-go/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "redis-dump-go";
> +  version = "0.8.2";
> +
> +  vendorHash = null;
> +

```suggestion
```
