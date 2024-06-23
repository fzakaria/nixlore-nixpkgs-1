From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: 5.18 -> 5.19
Date: Sun, 23 Jun 2024 09:02:12 +0000
Message-ID: <321780.rc1650023496@nixpkgs.nixlore.dev>
In-Reply-To: <321780.patch.4154834be5af@nixpkgs.nixlore.dev>
References: <321780@nixpkgs.nixlore.dev> <321780.patch.4154834be5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321780#discussion_r1650023496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
> @@ -27,11 +27,12 @@
> [...]
> +  version = "5.1.9";
>  
>    src = fetchurl {
> -    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
> -    sha256 = "sha256-KxNLae/uTYL1m/X+/7wr7hhKfw31NpB9Mw9RzfrTuus=";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
> +    curlOpts = "--location";
> +    sha256 = "sha256-J5kLqXCMnGb0ZMhES6PQIPjN51ptlBGj4Fy8qSzJ6Qg=";

```suggestion
    hash = "sha256-J5kLqXCMnGb0ZMhES6PQIPjN51ptlBGj4Fy8qSzJ6Qg=";
```
