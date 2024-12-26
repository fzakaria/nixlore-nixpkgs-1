From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] miniforge: added default.nix
Date: Thu, 26 Dec 2024 18:51:23 +0000
Message-ID: <368381.rc1898063380@nixpkgs.nixlore.dev>
In-Reply-To: <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev> <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381#discussion_r1898063380
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "24.11.0-0";
> +
> +  src = fetchFromGitHub {
> +    owner = "conda-forge";
> +    repo = "miniforge";
> +    rev = version;
> +    sha256 =
> +      "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ=";

```suggestion
    hash = "sha256-Mtw0TI5LWv7aC2kCx7EStYXEUa9J3xTwUPpN/z9GvAQ="; 
```
