From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetrim: init at 0.0.1
Date: Thu, 07 Nov 2024 18:03:14 +0000
Message-ID: <354130.rc1833141983@nixpkgs.nixlore.dev>
In-Reply-To: <354130.patch.c5edbce75d1b@nixpkgs.nixlore.dev>
References: <354130@nixpkgs.nixlore.dev> <354130.patch.c5edbce75d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354130#discussion_r1833141983
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubetrim/package.nix b/pkgs/by-name/ku/kubetrim/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  name = "kubetrim";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexellis";
> +    repo = "kubetrim";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
