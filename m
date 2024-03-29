From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetznerHEAD: init at 0.9pre20221026.
Date: Fri, 29 Mar 2024 16:17:05 +0000
Message-ID: <300023.rc1544662501@nixpkgs.nixlore.dev>
In-Reply-To: <300023.patch.605bd14107cd@nixpkgs.nixlore.dev>
References: <300023@nixpkgs.nixlore.dev> <300023.patch.605bd14107cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300023#discussion_r1544662501
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hetzner/default.nix b/pkgs/development/python-modules/hetzner/default.nix
> @@ -1,18 +1,26 @@
> [...]
> +  version-info = if head then {
> +    version = "0.9pre20221026";
> +    rev = "e9f802c7b37a23efa3e6411364a5333c9c956258";
> +    sha256 = "sha256-s0d0rTK5sZVE6H/cESvc/IXenDdM2oZvdlx6k5fA5W8=";
> +  } else rec {
> +    version = "0.8.3";
> +    rev = "v${version}";
> +    sha256 = "0nhm7j2y4rgmrl0c1rklg982qllp7fky34dchqwd4czbsdnv9j7a";

Prefer hash instead of sha256
```suggestion
    hash = "0nhm7j2y4rgmrl0c1rklg982qllp7fky34dchqwd4czbsdnv9j7a";
```
