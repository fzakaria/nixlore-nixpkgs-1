From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: use nurl instead of nix-prefetch in update script
Date: Sun, 17 Nov 2024 20:58:03 +0000
Message-ID: <356772.rc1845643251@nixpkgs.nixlore.dev>
In-Reply-To: <356772.patch.e2048ac05ba5@nixpkgs.nixlore.dev>
References: <356772@nixpkgs.nixlore.dev> <356772.patch.e2048ac05ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356772#discussion_r1845643251
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl gnugrep gnused jq yq-go nix-prefetch
> +#!nix-shell -i bash -p curl gnugrep gnused jq yq-go nurl

```suggestion
#!nix-shell -i bash -p curl gnugrep gnused jq nurl yq-go
```
(Keeping alphabetical order)
