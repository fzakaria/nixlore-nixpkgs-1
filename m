From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altdns: init at unstable-2021-09-09
Date: Tue, 16 Jan 2024 19:20:18 +0000
Message-ID: <280967.rc1453900209@nixpkgs.nixlore.dev>
In-Reply-To: <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
References: <280967@nixpkgs.nixlore.dev> <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280967#discussion_r1453900209
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    --replace "argparse" "configargparse"
> +  '';
> +
> +  postInstall = ''
> +    cp $src/words.txt $out/
> +  '';
> +
> +  #Project has no tests

```suggestion
  # Project has no tests
```
