From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Mon, 04 Mar 2024 01:20:19 +0000
Message-ID: <292837.rc1510478460@nixpkgs.nixlore.dev>
In-Reply-To: <292837.patch.1e04dc2a54cb@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev> <292837.patch.1e04dc2a54cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#discussion_r1510478460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -18,33 +18,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "persepolisdm";
>      repo = "persepolis";
> -    rev = version;
> -    sha256 = "1rh7q432ynbysapsd075nif975ync71icpb71x2mb4j8jx1vzs45";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";

```suggestion
    hash = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
```
