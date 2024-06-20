From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Thu, 20 Jun 2024 11:56:11 +0000
Message-ID: <296637.rc1647457740@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.7daea2ac5db7@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.7daea2ac5db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1647457740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmr-btc-swap/package.nix b/pkgs/by-name/xm/xmr-btc-swap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "xmr-btc-swap";
> +  version = "0.13.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "comit-network";
> +    repo = pname;

```suggestion
    repo = "xmr-btc-swap";
```
