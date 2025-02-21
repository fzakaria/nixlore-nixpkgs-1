From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netron: init at 8.1.8
Date: Fri, 21 Feb 2025 05:43:58 +0000
Message-ID: <383847.rc1964883113@nixpkgs.nixlore.dev>
In-Reply-To: <383847.patch.13189faffe55@nixpkgs.nixlore.dev>
References: <383847@nixpkgs.nixlore.dev> <383847.patch.13189faffe55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383847#discussion_r1964883113
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netron/package.nix b/pkgs/by-name/ne/netron/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "netron";
> +  version = "8.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "lutzroeder";
> +    repo = "netron";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
