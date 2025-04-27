From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 27 Apr 2025 19:37:56 +0000
Message-ID: <400088.rc2062706638@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2062699836@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2062699836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062706638
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/bin
> +    cp horusmapper.py $out/
> +    cp -r chasemapper $out/
> +    cp -r static $out/
> +    cp -r templates $out/
> +    chmod +x $out/horusmapper.py
> +    echo $out/horusmapper.py '"$@"' > $out/bin/chasemapper
> +    chmod +x $out/bin/chasemapper

I normally leave things unresolved until the original person can re-review and verify that it's fixed to their specification. But I will keep in mind in the future that nixpkgs etiquette is different!
