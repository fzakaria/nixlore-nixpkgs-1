From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knock: init at 0.0.2
Date: Fri, 08 Mar 2024 08:05:49 +0000
Message-ID: <294140.rc1517364764@nixpkgs.nixlore.dev>
In-Reply-To: <294140.patch.87cc7dc3e018@nixpkgs.nixlore.dev>
References: <294140@nixpkgs.nixlore.dev> <294140.patch.87cc7dc3e018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294140#discussion_r1517364764
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/knock/package.nix b/pkgs/tools/networking/knock/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "knock";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "nat-418";
> +    repo = pname;
> +    rev = "a3749685381cae178bb5836c67645e0fce7aa1d0";

The source is [tagged](https://github.com/nat-418/knock/releases/tag/v0.0.2).

```suggestion
    rev = "refs/tags/v${version}";
```
