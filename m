From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ngrok: 3.10.1 -> 3.13.0
Date: Sun, 21 Jul 2024 18:51:51 +0000
Message-ID: <328897.rc1685794213@nixpkgs.nixlore.dev>
In-Reply-To: <328897.patch.020d9ed54321@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev> <328897.patch.020d9ed54321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897#discussion_r1685794213
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
> @@ -1,20 +1,20 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -p httpie
> +#!nix-shell -p xh

```suggestion
#!nix-shell -i bash -p jq xh
```
