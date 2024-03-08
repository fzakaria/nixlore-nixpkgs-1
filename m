From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icecream: 2020-04-15 -> 1.4
Date: Fri, 08 Mar 2024 11:10:06 +0000
Message-ID: <288524.rc1517580880@nixpkgs.nixlore.dev>
In-Reply-To: <288524.patch.14e874eedfd6@nixpkgs.nixlore.dev>
References: <288524@nixpkgs.nixlore.dev> <288524.patch.14e874eedfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288524#discussion_r1517580880
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icecream/default.nix b/pkgs/servers/icecream/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "1.4";
>  
>    src = fetchFromGitHub {
>      owner = "icecc";
>      repo = pname;
> -    rev = "c370c4d701d05e1872d44d1c1642a774a7f25807";
> -    sha256 = "0ld2ihd39irlk4wshpbw7inmgyl3x0gbkgsy10izcm1wwfc0x2ac";
> +    rev = "cd74801e0fa4e83e3ae254ca1d7fe98642f36b89";

```suggestion
    rev = "v${version}";
```
