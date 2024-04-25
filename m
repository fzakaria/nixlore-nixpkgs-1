From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Thu, 25 Apr 2024 09:28:31 +0000
Message-ID: <303912.rc1579169771@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1579169771
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/package.nix b/pkgs/by-name/li/littlenavmap/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  pname = "littlenavmap";
> +  version = "3.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "albar965";
> +    repo = "littlenavmap";
> +    rev = "v${version}";
> +    sha256 = "sha256-u3H2U+8HZD18Yt6UB7QTTQOrrzN03PGolbFYddG8AIc=";

```suggestion
    hash = "sha256-u3H2U+8HZD18Yt6UB7QTTQOrrzN03PGolbFYddG8AIc=";
```
