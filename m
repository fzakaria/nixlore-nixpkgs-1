From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Fri, 19 Jan 2024 23:48:15 +0000
Message-ID: <282148.rc1460016716@nixpkgs.nixlore.dev>
In-Reply-To: <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev> <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#discussion_r1460016716
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,89 +1,62 @@
> [...]
> +  version = "2.29.5268.102";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "mozc";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-sgsfJZALpPHFB5bXu4OkRssViRDaPcgLfEyGhbqvJbI=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
